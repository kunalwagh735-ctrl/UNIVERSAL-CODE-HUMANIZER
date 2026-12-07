<#
.SYNOPSIS
  Universal Code Humanizer v2.1.1 — Cross-Platform Installer (Windows PowerShell)

.DESCRIPTION
  Safely installs Universal Code Humanizer skill files for Claude Code, OpenAI Codex,
  Cursor, GitHub Copilot, or Windsurf. Defaults to local repository installation when
  run from a cloned or extracted copy of the repository.

.EXAMPLE
  # Safer local workflow (after cloning/extracting and inspecting this script):
  .\integrations\github-connect\install.ps1 -Target claude-project
  .\integrations\github-connect\install.ps1 -Target codex-global

.EXAMPLE
  # Optional remote download mode (explicit GitHub owner required):
  .\integrations\github-connect\install.ps1 -Source remote -Owner <GITHUB_OWNER> -Target codex-project
#>

[CmdletBinding()]
param(
  [ValidateSet("claude-project", "claude-global", "codex-project", "codex-global", "codex", "cursor", "copilot", "windsurf")]
  [string]$Target = "claude-project",

  [ValidateSet("auto", "local", "remote")]
  [string]$Source = "auto",

  [string]$Owner = $(if ($env:UCH_GITHUB_OWNER) { $env:UCH_GITHUB_OWNER } else { "<GITHUB_OWNER>" }),
  [string]$Repo = $(if ($env:UCH_GITHUB_REPO) { $env:UCH_GITHUB_REPO } else { "universal-code-humanizer" }),
  [string]$Branch = $(if ($env:UCH_GITHUB_BRANCH) { $env:UCH_GITHUB_BRANCH } else { "main" }),
  [string]$DestDir = "",

  [switch]$Backup,
  [switch]$Force,
  [switch]$Help
)

$ErrorActionPreference = "Stop"

if ($Help) {
  Write-Host @"
Universal Code Humanizer v2.1.1 Installer (PowerShell)

Usage:
  .\integrations\github-connect\install.ps1 [options]

Options:
  -Target <name>     claude-global   (~/.claude/skills/universal-code-humanizer)
                     claude-project  (.claude/skills/universal-code-humanizer)
                     codex-global    (~/.agents/skills/universal-code-humanizer)
                     codex-project   (.agents/skills/universal-code-humanizer)
                     codex           (alias for codex-project)
                     cursor          (.cursorrules)
                     copilot         (.github/copilot-instructions.md)
                     windsurf        (.windsurfrules)
  -Source <mode>     auto | local | remote (default: auto; prefers local repo if found)
  -Owner <user>      GitHub username/org for -Source remote (or set UCH_GITHUB_OWNER)
  -Repo <name>       GitHub repository name (default: universal-code-humanizer)
  -Branch <branch>   GitHub branch/tag name (default: main)
  -DestDir <path>    Override destination path
  -Backup            Archive existing destination with timestamp before installing
  -Force             Overwrite existing destination without backup
  -Help              Display this help text

Security note:
  Prefer cloning/downloading the repository, inspecting this script, and running it
  locally (-Source local) instead of piping remote scripts directly into Invoke-Expression.
"@
  exit 0
}

$RequiredSkillFiles = @(
  "SKILL.md",
  "README.md",
  "AGENTS.md",
  "references/ai-fingerprint-catalog.md",
  "references/language-playbooks.md",
  "references/instruction-precedence.md",
  "references/stylometric-audit-rubric.md",
  "examples/before-after.md",
  "scripts/audit-slop.mjs"
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$LocalRepoRoot = (Resolve-Path (Join-Path $ScriptDir "..\..")).Path

if ($Source -eq "auto") {
  if (Test-Path (Join-Path $LocalRepoRoot "SKILL.md")) {
    $Source = "local"
  } else {
    $Source = "remote"
  }
}

function Test-RemoteConfig {
  $Placeholders = @("", "<GITHUB_OWNER>", "{{GITHUB_OWNER}}")
  if (($Placeholders -contains $Owner) -or ($Owner -match '^(?i)your[-_]?user')) {
    throw "Remote installation requires a real GitHub owner. Pass -Owner <your-github-owner>, set UCH_GITHUB_OWNER, or run locally from a cloned repo."
  }
  if ($Owner -notmatch '^[A-Za-z0-9]([A-Za-z0-9-]{0,37}[A-Za-z0-9])?$') {
    throw "Invalid GitHub owner '$Owner'."
  }
  if ($Repo -notmatch '^[A-Za-z0-9._-]+$') {
    throw "Invalid repository name '$Repo'."
  }
  if ($Branch -notmatch '^[A-Za-z0-9._/-]+$') {
    throw "Invalid branch name '$Branch'."
  }
}

$StageDir = Join-Path ([System.IO.Path]::GetTempPath()) ("uch-stage-" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $StageDir -Force | Out-Null

function Get-IntoStage {
  param([string]$RelPath)

  $StageDest = Join-Path $StageDir ($RelPath -replace '/', [System.IO.Path]::DirectorySeparatorChar)
  $StageParent = Split-Path -Parent $StageDest
  if ($StageParent -and -not (Test-Path $StageParent)) {
    New-Item -ItemType Directory -Path $StageParent -Force | Out-Null
  }

  if ($Source -eq "local") {
    $LocalSrc = Join-Path $LocalRepoRoot ($RelPath -replace '/', [System.IO.Path]::DirectorySeparatorChar)
    if (-not (Test-Path $LocalSrc)) {
      throw "Required local file missing: $LocalSrc"
    }
    Copy-Item -LiteralPath $LocalSrc -Destination $StageDest -Force
  } else {
    $Url = "https://raw.githubusercontent.com/$Owner/$Repo/$Branch/$RelPath"
    try {
      $Response = Invoke-WebRequest -Uri $Url -OutFile $StageDest -UseBasicParsing -PassThru
      if ($Response -and $Response.StatusCode -and $Response.StatusCode -ne 200) {
        throw "Unexpected HTTP status $($Response.StatusCode) for $Url"
      }
    } catch {
      throw "Failed to download '$Url': $($_.Exception.Message)"
    }
  }

  $FileInfo = Get-Item -LiteralPath $StageDest
  if ($FileInfo.Length -le 0) {
    throw "Validated file is empty: $RelPath"
  }
}

function Prepare-ExistingPath {
  param([string]$TargetPath)

  if (Test-Path -LiteralPath $TargetPath) {
    if ($Backup) {
      $Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
      $BackupPath = "$TargetPath.bak.$Stamp"
      Move-Item -LiteralPath $TargetPath -Destination $BackupPath
      Write-Host "Backed up existing installation to: $BackupPath"
    } elseif ($Force) {
      Remove-Item -LiteralPath $TargetPath -Recurse -Force
    } else {
      throw "Destination already exists: $TargetPath. Re-run with -Backup to archive it, or -Force to overwrite."
    }
  }
}

function Install-SkillBundle {
  param([string]$Destination)

  foreach ($Rel in $RequiredSkillFiles) {
    Get-IntoStage -RelPath $Rel
  }

  $StagedSkill = Join-Path $StageDir "SKILL.md"
  $FirstLine = (Get-Content -LiteralPath $StagedSkill -TotalCount 1).Trim()
  if ($FirstLine -ne "---") {
    throw "SKILL.md is missing valid YAML frontmatter."
  }

  Prepare-ExistingPath -TargetPath $Destination
  New-Item -ItemType Directory -Path $Destination -Force | Out-Null

  foreach ($Rel in $RequiredSkillFiles) {
    $Src = Join-Path $StageDir ($Rel -replace '/', [System.IO.Path]::DirectorySeparatorChar)
    $Dst = Join-Path $Destination ($Rel -replace '/', [System.IO.Path]::DirectorySeparatorChar)
    $DstParent = Split-Path -Parent $Dst
    if ($DstParent -and -not (Test-Path $DstParent)) {
      New-Item -ItemType Directory -Path $DstParent -Force | Out-Null
    }
    Copy-Item -LiteralPath $Src -Destination $Dst -Force
  }

  Write-Host "Installed Universal Code Humanizer v2.1.1 ($Source) to: $Destination"
  Write-Host "Verified $($RequiredSkillFiles.Count) required skill files."
}

function Install-SingleFile {
  param([string]$RelPath, [string]$DestinationFile)

  Get-IntoStage -RelPath $RelPath
  Prepare-ExistingPath -TargetPath $DestinationFile
  $Parent = Split-Path -Parent $DestinationFile
  if ($Parent -and -not (Test-Path $Parent)) {
    New-Item -ItemType Directory -Path $Parent -Force | Out-Null
  }
  $Src = Join-Path $StageDir ($RelPath -replace '/', [System.IO.Path]::DirectorySeparatorChar)
  Copy-Item -LiteralPath $Src -Destination $DestinationFile -Force
  Write-Host "Installed $RelPath ($Source) to: $DestinationFile"
}

try {
  if ($Source -eq "remote") {
    Test-RemoteConfig
  }

  switch ($Target) {
    "claude-global" {
      $Dst = if ($DestDir) { $DestDir } else { Join-Path $env:USERPROFILE ".claude\skills\universal-code-humanizer" }
      Install-SkillBundle -Destination $Dst
    }
    "claude-project" {
      $Dst = if ($DestDir) { $DestDir } else { ".claude\skills\universal-code-humanizer" }
      Install-SkillBundle -Destination $Dst
    }
    "codex-global" {
      $Dst = if ($DestDir) { $DestDir } else { Join-Path $env:USERPROFILE ".agents\skills\universal-code-humanizer" }
      Install-SkillBundle -Destination $Dst
    }
    { $_ -eq "codex-project" -or $_ -eq "codex" } {
      $Dst = if ($DestDir) { $DestDir } else { ".agents\skills\universal-code-humanizer" }
      Install-SkillBundle -Destination $Dst
    }
    "cursor" {
      $Dst = if ($DestDir) { $DestDir } else { ".cursorrules" }
      Install-SingleFile -RelPath "integrations/ide/.cursorrules" -DestinationFile $Dst
    }
    "copilot" {
      $Dst = if ($DestDir) { $DestDir } else { ".github\copilot-instructions.md" }
      Install-SingleFile -RelPath "integrations/ide/copilot-instructions.md" -DestinationFile $Dst
    }
    "windsurf" {
      $Dst = if ($DestDir) { $DestDir } else { ".windsurfrules" }
      Install-SingleFile -RelPath "integrations/ide/windsurf-rules.md" -DestinationFile $Dst
    }
  }
} finally {
  if (Test-Path -LiteralPath $StageDir) {
    Remove-Item -LiteralPath $StageDir -Recurse -Force -ErrorAction SilentlyContinue
  }
}

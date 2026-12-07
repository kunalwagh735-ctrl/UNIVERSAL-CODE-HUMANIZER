# Universal Code Humanizer (`v2.1.0`)

A portable, language-agnostic **Agent Skill** and reference kit for reviewing, refactoring, and simplifying source code in any programming language. It removes redundant boilerplate, duplication, generic placeholder naming, and unnecessary abstractions while preserving observable behavior and following established repository conventions.

> **Repository Placeholder Notice:** Replace `<GITHUB_OWNER>` in all example URLs and commands below with your actual GitHub username or organization after publishing this repository. No live GitHub repository URL is assumed.

---

## Project Overview

Generated or rushed code often introduces subtle maintenance overhead: narrating comments, decorative section banners, single-use wrappers, generic names (`processData`, `handleItem`), silent `catch` blocks, and mismatched style. **Universal Code Humanizer** packages a structured Agent Skill (`SKILL.md`), four in-depth engineering reference guides, multi-language examples, a zero-dependency local static pattern scanner, and per-host integration files.

This kit is designed purely to improve **code quality, readability, and maintainability**—not to conceal authorship or evade AI detection tools.

---

## Features

- **Portable Agent Skill (`SKILL.md`):** Valid YAML frontmatter, concise ≤200-character description for broad host compatibility, 7-Layer Naturalization Pipeline, and 5 operating modes (`humanize`, `audit`, `guard`, `style-clone`, `minimal`).
- **Tier 0 Directive Precedence Engine:** Respects explicit user constraints (`@mode`, `@level`, `@comments`, `@diff`, `@deps`, `@output`, `@api`) without drifting from requested scope or public contracts.
- **42-Pattern Boilerplate Catalog (`references/ai-fingerprint-catalog.md`):** Concrete naming, comment, control-flow, abstraction, error-handling, and cleanup rules.
- **20-Language Idiom Playbooks (`references/language-playbooks.md`):** Language-native guidance for Python, TypeScript/JavaScript/React, Go, Rust, C/C++, Java/Kotlin, C#/.NET, PHP, Ruby, Swift, Dart/Flutter, SQL, Bash/PowerShell, HTML/CSS, Solidity, R/MATLAB/Julia, and Docker/YAML.
- **10-Dimension Quality Rubric (`references/stylometric-audit-rubric.md`):** Pre-output engineering review checklist.
- **Safe Local-First Installers:** Hardened Bash (`install.sh`) and PowerShell (`install.ps1`) scripts with staging validation, overwrite protection (`--backup` / `--force`), and configurable GitHub owner/repo/branch.
- **Zero-Dependency Static Pattern Scanner (`scripts/audit-slop.mjs`):** Local Node.js CLI heuristic scanner for common boilerplate patterns (does not modify files and is not an AI detector).

---

## Directory Structure

```text
universal-code-humanizer/
├── SKILL.md                                   # Master Agent Skill specification (v2.1.0)
├── README.md                                  # Release documentation and setup guide
├── CHANGELOG.md                               # Version history (v2.1.0)
├── AGENTS.md                                  # Agent instructions for Codex / CLI agents
├── .gitignore                                 # Local OS/temp ignores (excludes no skill files)
├── references/
│   ├── ai-fingerprint-catalog.md              # 42 boilerplate & code-smell patterns
│   ├── instruction-precedence.md              # 5-tier user directive precedence & seniority levels
│   ├── language-playbooks.md                  # Native idioms across 20 languages
│   └── stylometric-audit-rubric.md            # 10-dimension code quality review rubric
├── examples/
│   └── before-after.md                        # TypeScript, Python 3.10+, and Go refactoring examples
├── scripts/
│   └── audit-slop.mjs                         # Zero-dependency Node.js static pattern scanner
└── integrations/
    ├── claude/
    │   ├── README.md                          # Claude.ai ZIP upload vs Claude Code guide
    │   └── CLAUDE.md                          # Drop-in Claude Projects / repo rules
    ├── chatgpt/
    │   ├── custom-gpt-instructions.md         # Custom GPT instructions (<8,000 chars)
    │   ├── openapi-schema.yaml                # Read-only OpenAPI 3.1.0 GitHub reference reader
    │   └── project-instructions.md            # Custom GPT, Actions & ChatGPT Projects guide
    ├── ide/
    │   ├── .cursorrules                       # Cursor rules file
    │   ├── copilot-instructions.md            # GitHub Copilot instructions
    │   └── windsurf-rules.md                  # Windsurf rules file
    └── github-connect/
        ├── install.sh                         # Bash installer (macOS / Linux / WSL)
        ├── install.ps1                        # PowerShell installer (Windows)
        └── raw-url-loader.md                  # Manual session-scoped raw URL prompt template
```

---

## Supported Integrations

This repository is a **portable Agent Skill and configuration kit**—it is **not** a one-click universal installer, **not** an MCP server, and **not** an official ChatGPT plugin. Each host uses its own setup mechanism:

| Host / Tool | Integration Mechanism | Destination / Setup |
| :--- | :--- | :--- |
| **Claude.ai (Web / Desktop)** | Uploaded Skill ZIP | Upload `universal-code-humanizer-v2.1.0.zip` in Settings → Capabilities → Skills |
| **Claude Code** | Local filesystem Skill | User: `~/.claude/skills/universal-code-humanizer`<br>Project: `.claude/skills/universal-code-humanizer` |
| **OpenAI Codex** | Local filesystem Skill + `AGENTS.md` | User: `~/.agents/skills/universal-code-humanizer`<br>Project: `.agents/skills/universal-code-humanizer` |
| **ChatGPT Skills** | Host-managed (plan-dependent) | Availability depends on OpenAI's plan rollout; cannot be auto-installed from a GitHub URL |
| **ChatGPT Custom GPTs** | Manual Instructions + Knowledge + optional OpenAPI Action | Paste `integrations/chatgpt/custom-gpt-instructions.md`; Action (`openapi-schema.yaml`) fetches Markdown on demand and does **not** install a persistent Skill |
| **Cursor** | Workspace rules file | Copy `integrations/ide/.cursorrules` to `.cursorrules` |
| **GitHub Copilot** | Repository instructions file | Copy `integrations/ide/copilot-instructions.md` to `.github/copilot-instructions.md` |
| **Windsurf** | Workspace rules file | Copy `integrations/ide/windsurf-rules.md` to `.windsurfrules` |
| **Gemini CLI** | Context / instructions file | Reference `AGENTS.md` or `SKILL.md` in your workspace configuration |

---

## Installation Instructions

### Recommended Safe Workflow (Local Clone / Archive)

1. **Download or clone** the repository (or extract `universal-code-humanizer-v2.1.0.zip`):
   ```bash
   git clone https://github.com/<GITHUB_OWNER>/universal-code-humanizer.git
   cd universal-code-humanizer
   ```
2. **Inspect the installer** before executing it:
   - macOS / Linux / WSL: `less integrations/github-connect/install.sh`
   - Windows PowerShell: `Get-Content .\integrations\github-connect\install.ps1`
3. **Run the local installer** for your target host:

   **Claude Code**
   ```bash
   # User-level (~/.claude/skills/universal-code-humanizer)
   bash integrations/github-connect/install.sh --target claude-global

   # Project-level (.claude/skills/universal-code-humanizer)
   bash integrations/github-connect/install.sh --target claude-project
   ```

   **OpenAI Codex**
   ```bash
   # User-level (~/.agents/skills/universal-code-humanizer)
   bash integrations/github-connect/install.sh --target codex-global

   # Project-level (.agents/skills/universal-code-humanizer)
   bash integrations/github-connect/install.sh --target codex-project
   ```

   **IDE Rules (Cursor / GitHub Copilot / Windsurf)**
   ```bash
   bash integrations/github-connect/install.sh --target cursor
   bash integrations/github-connect/install.sh --target copilot
   bash integrations/github-connect/install.sh --target windsurf
   ```

   **Windows PowerShell**
   ```powershell
   .\integrations\github-connect\install.ps1 -Target claude-global
   .\integrations\github-connect\install.ps1 -Target codex-global
   .\integrations\github-connect\install.ps1 -Target codex-project
   ```

4. **Verify installed files:**
   ```bash
   # Example for Codex user-level install
   ls -la ~/.agents/skills/universal-code-humanizer
   # Example for Claude Code user-level install
   ls -la ~/.claude/skills/universal-code-humanizer
   ```

### Claude.ai ZIP Upload

Upload `universal-code-humanizer-v2.1.0.zip` directly via **Claude.ai → Settings → Capabilities → Skills**. See [`integrations/claude/README.md`](integrations/claude/README.md).

### ChatGPT Custom GPT & Projects

Follow [`integrations/chatgpt/project-instructions.md`](integrations/chatgpt/project-instructions.md). Remember to replace `<GITHUB_OWNER>` in [`integrations/chatgpt/openapi-schema.yaml`](integrations/chatgpt/openapi-schema.yaml) if you enable the optional read-only GitHub Action.

### Optional Remote Download Mode (Security Caution)

Both installers support fetching files directly from a public GitHub repository using `--source remote` / `-Source remote` once you explicitly supply your GitHub username:

```bash
# First download and inspect install.sh; never pipe uninspected remote scripts directly to bash
bash install.sh --source remote --owner <GITHUB_OWNER> --repo universal-code-humanizer --branch main --target codex-global
```

```powershell
# First download and inspect install.ps1; never pipe uninspected remote scripts to iex
.\install.ps1 -Source remote -Owner <GITHUB_OWNER> -Repo universal-code-humanizer -Branch main -Target codex-global
```

You can also configure `UCH_GITHUB_OWNER`, `UCH_GITHUB_REPO`, and `UCH_GITHUB_BRANCH` environment variables. Remote mode refuses to run if `<GITHUB_OWNER>` is left as a placeholder.

---

## Usage Examples

### Prompting an Agent with Inline Directives

- **Read-only code review:**
  `"Use Universal Code Humanizer in @mode=audit on src/billing.ts. Do not edit files."`
- **Behavior-preserving cleanup:**
  `"Humanize this Python module with @api=strict @comments=why-only. Keep compatibility with Python 3.10."`
- **New feature in Guard mode:**
  `"@mode=guard @level=senior Implement webhook signature verification using existing repo crypto helpers."`
- **Repository convention alignment:**
  `"@mode=style-clone Match the conventions in src/orders.go while refactoring src/refunds.go."`

### Running the Local Static Pattern Scanner

```bash
node scripts/audit-slop.mjs ./src
node scripts/audit-slop.mjs ./src --json
node scripts/audit-slop.mjs ./src --fail-on-findings
```

---

## Requirements

- **Agent Skill Markdown files:** No dependencies; works with any text-capable or Agent Skills host.
- **Bash installer (`install.sh`):** Bash 4+ (macOS/Linux/WSL); `curl` required only when using `--source remote`.
- **PowerShell installer (`install.ps1`):** Windows PowerShell 5.1+ or PowerShell 7+.
- **Static pattern scanner (`scripts/audit-slop.mjs`):** Node.js 18+ (zero external npm dependencies).

---

## Security Notes

- **Inspect before executing:** Always download/clone and inspect `install.sh` or `install.ps1` before running. Avoid piping remote URLs directly into `bash` or `Invoke-Expression`.
- **No silent overwrites:** Both installers abort if the destination already exists unless you explicitly pass `--backup` / `-Backup` (archives existing copy with a timestamp) or `--force` / `-Force`.
- **Staging validation:** Required files are staged and checked (non-empty, valid `SKILL.md` frontmatter) before modifying any destination directory.
- **No secrets in code or logs:** `SKILL.md` forbids printing credentials, weakening authentication/validation, or executing untrusted commands blindly.

---

## Limitations

- **Not an AI detector or detector-evasion tool:** Neither the skill nor `scripts/audit-slop.mjs` can reliably determine human vs. AI authorship or guarantee third-party detector scores.
- **Heuristic static scanner:** `scripts/audit-slop.mjs` uses regex patterns for common boilerplate smells; it does not parse full ASTs and may miss structural issues or require human review for edge cases.
- **Per-host setup required:** A single GitHub link does not automatically install persistent skills across every AI platform.
- **OpenAPI Action scope:** ChatGPT Custom GPT Actions read public raw files per conversation and require your repository to be public with `<GITHUB_OWNER>` configured.

---

## Troubleshooting

- **`Destination already exists` during install:** Re-run with `--backup` (PowerShell: `-Backup`) to archive your previous copy safely, or `--force` (`-Force`) to replace it.
- **`Remote installation requires a real GitHub owner`:** Pass `--owner <your-github-username>` (or set `UCH_GITHUB_OWNER`), or run locally from a cloned copy with `--source local`.
- **PowerShell execution policy blocks `install.ps1`:** Inspect the file first, then run `powershell -ExecutionPolicy Bypass -File .\integrations\github-connect\install.ps1 -Target claude-project`.
- **`node: command not found` when running `audit-slop.mjs`:** Install Node.js 18+ from nodejs.org. The skill Markdown files themselves do not require Node.js.

---

## Contributing

1. Fork or branch from `main`.
2. Keep edits aligned with `SKILL.md` ethics (code quality and maintainability—no authorship concealment or detector-evasion tactics).
3. Update `references/`, `examples/`, and `CHANGELOG.md` whenever changing rules or installer targets.
4. Run local validation checks before opening a pull request:
   - `bash -n integrations/github-connect/install.sh`
   - `node scripts/audit-slop.mjs --help`
   - Verify all internal relative Markdown links resolve and no placeholder usernames leak into live URLs.

---

## License Status

**Pending Repository Owner Confirmation.**

No `LICENSE` file is bundled in `v2.1.0` because authorship and redistribution rights for all combined materials must be explicitly confirmed by the repository owner before publishing an open-source license. Once confirmed, add a verified `LICENSE` file at the repository root and declare the matching SPDX identifier in `SKILL.md`.

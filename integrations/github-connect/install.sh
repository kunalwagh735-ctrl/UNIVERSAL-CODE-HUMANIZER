#!/usr/bin/env bash
set -euo pipefail

# Universal Code Humanizer v2.1.0 — Cross-Platform Installer (macOS / Linux / WSL)
#
# Recommended (safe local workflow):
#   1. Clone or extract the repository locally.
#   2. Inspect this script before running it.
#   3. Run: bash integrations/github-connect/install.sh --target claude-project
#
# Optional remote download mode (requires explicit --owner <GITHUB_OWNER>):
#   bash integrations/github-connect/install.sh --source remote --owner <GITHUB_OWNER> --target codex-global

TARGET="claude-project"
SOURCE_MODE="auto"
REPO_OWNER="${UCH_GITHUB_OWNER:-<GITHUB_OWNER>}"
REPO_NAME="${UCH_GITHUB_REPO:-universal-code-humanizer}"
BRANCH="${UCH_GITHUB_BRANCH:-main}"
DEST_ROOT=""
OVERWRITE_MODE="abort" # abort | backup | force

REQUIRED_SKILL_FILES=(
  "SKILL.md"
  "README.md"
  "AGENTS.md"
  "references/ai-fingerprint-catalog.md"
  "references/language-playbooks.md"
  "references/instruction-precedence.md"
  "references/stylometric-audit-rubric.md"
  "examples/before-after.md"
  "scripts/audit-slop.mjs"
)

usage() {
  cat <<'EOF'
Universal Code Humanizer v2.1.0 Installer (Bash)

Usage:
  bash integrations/github-connect/install.sh [options]

Options:
  --target <name>     Destination host target (default: claude-project)
                      Valid targets:
                        claude-global   -> ~/.claude/skills/universal-code-humanizer
                        claude-project  -> .claude/skills/universal-code-humanizer
                        codex-global    -> ~/.agents/skills/universal-code-humanizer
                        codex-project   -> .agents/skills/universal-code-humanizer
                        codex           -> alias for codex-project
                        cursor          -> .cursorrules
                        copilot         -> .github/copilot-instructions.md
                        windsurf        -> .windsurfrules
  --source <mode>     auto | local | remote (default: auto; prefers local repo if found)
  --owner <user>      GitHub username/org for --source remote (or set UCH_GITHUB_OWNER)
  --repo <name>       GitHub repository name (default: universal-code-humanizer)
  --branch <branch>   GitHub branch/tag name (default: main)
  --dest-dir <path>   Override target directory (useful for testing or custom paths)
  --backup            Move existing destination to a timestamped .bak copy before installing
  --force             Overwrite existing destination without creating a backup
  -h, --help          Show this help message and exit

Security note:
  Prefer cloning/downloading the repository, inspecting this script, and running
  it locally (--source local) rather than piping uninspected remote scripts to bash.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      [[ $# -ge 2 ]] || { echo "Error: --target requires a value." >&2; exit 1; }
      TARGET="$2"
      shift 2
      ;;
    --source)
      [[ $# -ge 2 ]] || { echo "Error: --source requires a value (auto|local|remote)." >&2; exit 1; }
      SOURCE_MODE="$2"
      shift 2
      ;;
    --owner)
      [[ $# -ge 2 ]] || { echo "Error: --owner requires a GitHub username or org." >&2; exit 1; }
      REPO_OWNER="$2"
      shift 2
      ;;
    --repo)
      [[ $# -ge 2 ]] || { echo "Error: --repo requires a repository name." >&2; exit 1; }
      REPO_NAME="$2"
      shift 2
      ;;
    --branch)
      [[ $# -ge 2 ]] || { echo "Error: --branch requires a branch name." >&2; exit 1; }
      BRANCH="$2"
      shift 2
      ;;
    --dest-dir)
      [[ $# -ge 2 ]] || { echo "Error: --dest-dir requires a path." >&2; exit 1; }
      DEST_ROOT="$2"
      shift 2
      ;;
    --backup)
      OVERWRITE_MODE="backup"
      shift
      ;;
    --force)
      OVERWRITE_MODE="force"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option '$1'. Run with --help for usage." >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOCAL_REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"

if [[ "$SOURCE_MODE" == "auto" ]]; then
  if [[ -f "${LOCAL_REPO_ROOT}/SKILL.md" ]]; then
    SOURCE_MODE="local"
  else
    SOURCE_MODE="remote"
  fi
fi

if [[ "$SOURCE_MODE" != "local" && "$SOURCE_MODE" != "remote" ]]; then
  echo "Error: Invalid --source '${SOURCE_MODE}'. Use auto, local, or remote." >&2
  exit 1
fi

validate_remote_config() {
  if [[ -z "$REPO_OWNER" || "$REPO_OWNER" == "<GITHUB_OWNER>" || "$REPO_OWNER" == "{{GITHUB_OWNER}}" || "$REPO_OWNER" =~ ^[Yy][Oo][Uu][Rr][-_]?[Uu][Ss][Ee][Rr] ]]; then
    echo "Error: Remote installation requires a real GitHub owner." >&2
    echo "Pass --owner <your-github-owner> or set UCH_GITHUB_OWNER, or run locally from a cloned repo." >&2
    exit 1
  fi
  if [[ ! "$REPO_OWNER" =~ ^[A-Za-z0-9]([A-Za-z0-9-]{0,37}[A-Za-z0-9])?$ ]]; then
    echo "Error: Invalid GitHub owner '${REPO_OWNER}'." >&2
    exit 1
  fi
  if [[ ! "$REPO_NAME" =~ ^[A-Za-z0-9._-]+$ ]]; then
    echo "Error: Invalid repository name '${REPO_NAME}'." >&2
    exit 1
  fi
  if [[ ! "$BRANCH" =~ ^[A-Za-z0-9._/-]+$ ]]; then
    echo "Error: Invalid branch name '${BRANCH}'." >&2
    exit 1
  fi
  if ! command -v curl >/dev/null 2>&1; then
    echo "Error: 'curl' is required for --source remote but was not found on PATH." >&2
    exit 1
  fi
}

STAGE_DIR="$(mktemp -d)"
cleanup() {
  rm -rf "$STAGE_DIR"
}
trap cleanup EXIT

fetch_into_stage() {
  local rel_path="$1"
  local dest="${STAGE_DIR}/${rel_path}"
  mkdir -p "$(dirname "$dest")"

  if [[ "$SOURCE_MODE" == "local" ]]; then
    local src="${LOCAL_REPO_ROOT}/${rel_path}"
    if [[ ! -f "$src" ]]; then
      echo "Error: Required local file missing: ${src}" >&2
      exit 1
    fi
    cp "$src" "$dest"
  else
    local url="https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${BRANCH}/${rel_path}"
    local http_code
    http_code="$(curl -sSL -w "%{http_code}" -o "$dest" "$url")" || {
      echo "Error: Failed to download ${url}" >&2
      exit 1
    }
    if [[ "$http_code" != "200" ]]; then
      echo "Error: HTTP ${http_code} downloading ${url}" >&2
      exit 1
    fi
  fi

  if [[ ! -s "$dest" ]]; then
    echo "Error: Validated file is empty: ${rel_path}" >&2
    exit 1
  fi
}

prepare_existing_path() {
  local target_path="$1"
  if [[ -e "$target_path" ]]; then
    case "$OVERWRITE_MODE" in
      abort)
        echo "Error: Destination already exists: ${target_path}" >&2
        echo "Re-run with --backup to archive the existing installation, or --force to overwrite." >&2
        exit 1
        ;;
      backup)
        local stamp
        stamp="$(date +%Y%m%d-%H%M%S)"
        local backup_path="${target_path}.bak.${stamp}"
        mv "$target_path" "$backup_path"
        echo "Backed up existing installation to: ${backup_path}"
        ;;
      force)
        rm -rf "$target_path"
        ;;
    esac
  fi
}

install_skill_bundle() {
  local dest_dir="$1"
  for rel in "${REQUIRED_SKILL_FILES[@]}"; do
    fetch_into_stage "$rel"
  done

  # Validate SKILL.md frontmatter header before touching destination
  local first_line
  first_line="$(head -n 1 "${STAGE_DIR}/SKILL.md" | tr -d '\r')"
  if [[ "$first_line" != "---" ]]; then
    echo "Error: Downloaded/local SKILL.md is missing valid YAML frontmatter." >&2
    exit 1
  fi

  prepare_existing_path "$dest_dir"
  mkdir -p "$dest_dir"
  for rel in "${REQUIRED_SKILL_FILES[@]}"; do
    mkdir -p "$(dirname "${dest_dir}/${rel}")"
    cp "${STAGE_DIR}/${rel}" "${dest_dir}/${rel}"
  done
  chmod +x "${dest_dir}/scripts/audit-slop.mjs"

  echo "Installed Universal Code Humanizer v2.1.0 (${SOURCE_MODE}) to: ${dest_dir}"
  echo "Verified ${#REQUIRED_SKILL_FILES[@]} required skill files."
}

install_single_file() {
  local rel_path="$1"
  local dest_file="$2"
  fetch_into_stage "$rel_path"
  prepare_existing_path "$dest_file"
  mkdir -p "$(dirname "$dest_file")"
  cp "${STAGE_DIR}/${rel_path}" "$dest_file"
  echo "Installed ${rel_path} (${SOURCE_MODE}) to: ${dest_file}"
}

if [[ "$SOURCE_MODE" == "remote" ]]; then
  validate_remote_config
fi

case "$TARGET" in
  claude-global)
    install_skill_bundle "${DEST_ROOT:-${HOME}/.claude/skills/universal-code-humanizer}"
    ;;
  claude-project)
    install_skill_bundle "${DEST_ROOT:-.claude/skills/universal-code-humanizer}"
    ;;
  codex-global)
    install_skill_bundle "${DEST_ROOT:-${HOME}/.agents/skills/universal-code-humanizer}"
    ;;
  codex-project|codex)
    install_skill_bundle "${DEST_ROOT:-.agents/skills/universal-code-humanizer}"
    ;;
  cursor)
    install_single_file "integrations/ide/.cursorrules" "${DEST_ROOT:-.cursorrules}"
    ;;
  copilot)
    install_single_file "integrations/ide/copilot-instructions.md" "${DEST_ROOT:-.github/copilot-instructions.md}"
    ;;
  windsurf)
    install_single_file "integrations/ide/windsurf-rules.md" "${DEST_ROOT:-.windsurfrules}"
    ;;
  *)
    echo "Error: Unsupported target '${TARGET}'." >&2
    echo "Valid targets: claude-global, claude-project, codex-global, codex-project, codex, cursor, copilot, windsurf" >&2
    exit 1
    ;;
esac

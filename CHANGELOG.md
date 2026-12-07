# Changelog

All notable changes to **Universal Code Humanizer** are documented in this file.

## [2.1.1] - 2026-12-07

### Fixed
- Corrected installer paths in the root and Claude integration documentation.
- Added explicit guidance to inspect remote installer scripts before executing them.
- Ignored the local .claude/ directory to prevent personal Claude Code files and settings from entering the repository.

### Release
- Aligned skill metadata, integration documentation, installers, and scanner version output with 2.1.1.

## [2.1.0] - 2026-12-07

### Fixed
- **SKILL.md metadata:** Updated `version` to `2.1.0`, shortened `description` to 169 characters (within the 200-character broad host compatibility guideline), tightened `compatibility` claims, and removed unverified `license: MIT` until repository ownership and licensing are formally confirmed.
- **Ethical style-alignment wording:** Replaced the authorship-concealment wording in `SKILL.md` with clear, ethical repository-convention matching wording (`"Match the repository's established naming, formatting, error-handling, and abstraction conventions without misrepresenting code authorship."`). Removed detector-evasion framing across `SKILL.md`, `references/`, and ChatGPT instructions.
- **Codex installation paths:** Replaced the obsolete dot-skills project path with official OpenAI Codex skill directories: `~/.agents/skills/universal-code-humanizer` (user-level, `codex-global`) and `.agents/skills/universal-code-humanizer` (project-level, `codex-project` / `codex`). Preserved Claude Code paths (`~/.claude/skills/universal-code-humanizer` and `.claude/skills/universal-code-humanizer`).
- **ChatGPT OpenAPI Action mismatch:** Fixed `integrations/chatgpt/custom-gpt-instructions.md` to reference the exact operation IDs defined in `integrations/chatgpt/openapi-schema.yaml` (`getMasterSkill`, `getFingerprintCatalog`, `getLanguagePlaybooks`, `getInstructionPrecedence`, `getAuditRubric`) instead of the nonexistent `getSkillFile`.
- **GitHub placeholder hygiene:** Standardized all repository URL templates on `<GITHUB_OWNER>` (removing generic placeholder usernames and unvalidated mustache tokens) and added strict placeholder rejection in both installers.
- **Code examples accuracy:** Added explicit Python 3.10+ union-type compatibility note and complete package/import/struct declarations for the Go example in `examples/before-after.md`.

### Security & Reliability
- **Hardened Bash & PowerShell installers (`install.sh`, `install.ps1`):**
  - Default to safe local repository installation (`--source local` / `-Source local`) when run inside a cloned/extracted repo.
  - Validate GitHub owner, repository, and branch parameters before remote requests; check HTTP 200 responses and non-empty downloaded files.
  - Stage all required files and validate `SKILL.md` YAML frontmatter before modifying target directories.
  - Prevent silent overwrites by aborting when destinations already exist unless `--backup` (`-Backup`) or `--force` (`-Force`) is passed.
  - Added `--help` / `-Help`, `--dest-dir` / `-DestDir`, safe path quoting for spaces, and environment variable configuration (`UCH_GITHUB_OWNER`, `UCH_GITHUB_REPO`, `UCH_GITHUB_BRANCH`).
- **Hardened static scanner (`scripts/audit-slop.mjs`):**
  - Clarified honestly that the tool is a heuristic static boilerplate/code-smell scanner—not an AI detector or automatic humanizer.
  - Added safe error handling for unreadable files, broken symlinks, binary files, and oversized files (>2 MB).
  - Added `--help`, `--fail-on-findings` (exit code `2`), expanded excluded directories (`.venv`, `.claude`, `.agents`, `coverage`, etc.), and reduced false positives on regex definitions.

### Documentation & Release Preparation
- Rewrote `README.md` with complete project overview, accurate per-host compatibility matrix, safer local installation workflow, security notes, limitations, troubleshooting, contribution guide, and explicit license status.
- Clarified Claude.ai ZIP upload vs. Claude Code filesystem installation in `integrations/claude/README.md`.
- Clarified ChatGPT Skills vs. Custom GPT Instructions/Knowledge vs. read-only OpenAPI Actions in `integrations/chatgpt/project-instructions.md`.
- Added `.gitignore` and this `CHANGELOG.md`.

## [2.0.0] - 2026-12-07
- Initial expanded multi-language Agent Skill kit with 4 reference guides, integration templates, examples, and CLI pattern scanner.

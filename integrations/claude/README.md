# Claude Integration Guide (Claude.ai Skills, Claude Code & Claude Projects)

Claude.ai web/desktop Skills and Claude Code CLI Skills use **different installation mechanisms**:
- **Claude.ai** accepts an uploaded `.zip` archive containing a single root folder (`universal-code-humanizer/SKILL.md` + optional subdirectories).
- **Claude Code** loads Skills directly from local filesystem directories (`~/.claude/skills/universal-code-humanizer` for user-level or `.claude/skills/universal-code-humanizer` for project-level).

---

## Option 1 — Claude.ai Web & Desktop (Uploaded Skill ZIP)

Verify your ZIP structure before uploading:
```text
universal-code-humanizer-v2.1.0.zip
└── universal-code-humanizer/
    ├── SKILL.md
    ├── README.md
    ├── AGENTS.md
    ├── references/
    ├── examples/
    ├── scripts/
    └── integrations/
```

Steps:
1. Open **Claude.ai** -> **Settings** -> **Capabilities** -> **Skills**.
2. Click **Upload Skill** and select `universal-code-humanizer-v2.1.0.zip`.
3. Enable **Universal Code Humanizer**.
4. Example prompts:
   - `"Use Universal Code Humanizer to review this Python module. Do not edit files."`
   - `"Humanize this TypeScript file while preserving all exported signatures."`
   - `"Use @mode=guard to implement this feature cleanly following existing repo conventions."`

---

## Option 2 — Claude Code (Recommended Safe Local Install)

1. Clone or extract the repository locally:
   ```bash
   git clone https://github.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER.git
   cd UNIVERSAL-CODE-HUMANIZER
   ```
2. Inspect `integrations/github-connect/install.sh` (or `install.ps1` on Windows).
3. Run the local installer:
   ```bash
   # User-level (~/.claude/skills/universal-code-humanizer)
   bash integrations/github-connect/install.sh --target claude-global

   # Project-level (.claude/skills/universal-code-humanizer)
   bash integrations/github-connect/install.sh --target claude-project
   ```
   On Windows PowerShell:
   ```powershell
   .\integrations\github-connect\install.ps1 -Target claude-global
   .\integrations\github-connect\install.ps1 -Target claude-project
   ```
4. Verify installed files:
   ```bash
   ls -la ~/.claude/skills/universal-code-humanizer
   ```

> **Note on remote installs:** From the repository root, inspect the installer first, then run:
> `bash integrations/github-connect/install.sh --source remote --owner kunalwagh735-ctrl --repo UNIVERSAL-CODE-HUMANIZER --branch main --target claude-global`
> Avoid piping uninspected remote scripts directly into `bash` or `Invoke-Expression`.

---

## Option 3 — Claude Projects (Custom Instructions + Knowledge)

1. Create or open a Claude Project.
2. Copy `integrations/claude/CLAUDE.md` into **Project Instructions**.
3. Upload `SKILL.md` and `references/*.md` into **Project Knowledge**.

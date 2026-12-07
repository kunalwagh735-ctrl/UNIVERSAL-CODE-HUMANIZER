# Manual GitHub Raw-URL Reference Loader

> **Important:** A raw GitHub URL **does not automatically install** a persistent Skill or plugin in Claude, ChatGPT, Codex, or any IDE. Each host has its own installation or configuration flow (see the main `README.md`).
>
> The URLs below are configured for the published repository.

---

## Configured Repository File URLs

Repository format:
`https://github.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER`

Raw file base URL:
`https://raw.githubusercontent.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER/main`

Individual raw file paths (available when the corresponding files exist on the public main branch):

- **Master Skill (`SKILL.md`):**
  `https://raw.githubusercontent.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER/main/SKILL.md`
- **Boilerplate & Pattern Catalog:**
  `https://raw.githubusercontent.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER/main/references/ai-fingerprint-catalog.md`
- **Multi-Language Playbooks:**
  `https://raw.githubusercontent.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER/main/references/language-playbooks.md`
- **Directive Precedence Rules:**
  `https://raw.githubusercontent.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER/main/references/instruction-precedence.md`
- **Quality Audit Rubric:**
  `https://raw.githubusercontent.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER/main/references/stylometric-audit-rubric.md`

---

## Session-Scoped Reference Prompt (For Web-Enabled Assistants)

If you want an assistant with web fetching enabled to read these rules for a **single conversation** (without installing a persistent Skill), paste the prompt below using the configured repository URLs:

```text
Fetch and follow the code-review and refactoring guidelines at:
https://raw.githubusercontent.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER/main/SKILL.md

When transforming code, also consult the matching language section at:
https://raw.githubusercontent.com/kunalwagh735-ctrl/UNIVERSAL-CODE-HUMANIZER/main/references/language-playbooks.md

Rules:
1. Follow every explicit user directive (@mode, @level, @comments, @diff, @deps, @api).
2. Preserve observable behavior and public contracts unless explicitly asked to change them.
3. Reply "Guidelines loaded" when ready.
```

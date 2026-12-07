# AGENTS.md — Universal Code Humanizer

This repository contains the **Universal Code Humanizer** Agent Skill (`SKILL.md`, v2.1.0). Coding agents that read `AGENTS.md` (such as OpenAI Codex, Claude Code, Gemini CLI, and compatible editors) should apply these guidelines when reviewing, refactoring, or authoring code:

1. **Read `SKILL.md` first** for the 7-Layer Naturalization Pipeline, Operating Modes (`humanize`, `audit`, `guard`, `style-clone`, `minimal`), and Tier 0 User Instruction Precedence Engine.
2. **Consult `references/language-playbooks.md`** for native idioms matching the project's exact language and runtime version.
3. **Consult `references/ai-fingerprint-catalog.md`** to remove common boilerplate smells (narrating comments, numbered step banners, stray emojis in code, generic identifiers like `processData`/`handleItem`, single-use interfaces, silent catch blocks, and debug debris).
4. **Preserve behavior and engineering ethics.** Never silently break exported signatures, return shapes, edge cases, error contracts, or security checks. Never misrepresent authorship or inject intentional flaws.
5. **Verify honestly.** Run existing project tests, typechecks, and linters when available. You may also run the bundled static pattern scanner:
   ```bash
   node scripts/audit-slop.mjs <path-to-file-or-dir>
   ```
   Never report checks as passed unless they were actually executed.

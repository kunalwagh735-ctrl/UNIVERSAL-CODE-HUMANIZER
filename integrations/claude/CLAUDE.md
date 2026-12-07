# CLAUDE.md — Universal Code Humanizer v2.1.1 Drop-In Rules

When reviewing, refactoring, or authoring code in this repository, follow these engineering guidelines:

1. **Obey explicit user directives first.** Preserve public APIs, CLI flags, return shapes, error types, and security checks unless explicitly asked to change them.
2. **Match existing repository conventions.** Follow this repo's established naming, formatting, import order, error-handling, and abstraction patterns without misrepresenting authorship.
3. **Remove common boilerplate smells:**
   - Syntax-narrating comments (`// Initialize array`, `# Loop through items`).
   - Numbered step headers (`// Step 1:`), decorative ASCII banners (`// === HELPERS ===`), stray emojis in code/comments, and echo docstrings that merely repeat typed signatures.
   - Generic placeholder identifiers (`processData`, `handleItem`, `dataManager`, `resultObj`, `tempVal`).
   - Single-use interfaces, `ServiceImpl` pairs, forwarding wrappers, and speculative unused flags.
   - Silent exception swallowing (`catch (e) {}`, `except Exception: pass`) and catch-log-return-null fallbacks.
   - Unused imports/variables and temporary debug prints.
4. **Prefer flat, native, idiomatic control flow.** Use guard clauses and early returns over deep `if/else` nesting. Keep comments concise and focused on `WHY`.
5. **Preserve integrity.** Never inject intentional bugs, fake typos, or obfuscation. Never claim checks passed unless you actually ran them.
6. For the full pattern catalog and 20-language playbooks, consult `SKILL.md` and `references/*.md` when installed in `.claude/skills/universal-code-humanizer/` or `~/.claude/skills/universal-code-humanizer/`.

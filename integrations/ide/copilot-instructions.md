# GitHub Copilot Instructions — Universal Code Humanizer
# Place at `.github/copilot-instructions.md` in any repository.

Follow these rules for all code generation, edits, and refactoring:

1. **Strict Directive & Behavior Fidelity:** Obey all explicit prompt constraints first. Preserve public APIs, return shapes, error types, and security invariants unless asked to change them.
2. **Codebase DNA Alignment:** Match the repository's existing formatting, naming style, error handling, and helper libraries rather than inventing parallel utilities.
3. **Zero Synthetic Slop:**
   - Do not write comments that narrate syntax, numbered step headers, decorative ASCII banners, emojis in code/comments, or redundant docstrings repeating typed signatures.
   - Do not use generic placeholder names (`processData`, `handleItem`, `dataManager`, `resultObj`, `tempVal`). Use real domain nouns and direct verbs.
   - Do not create single-use interfaces, passthrough wrappers, or speculative feature flags.
   - Do not swallow errors silently (`catch (e) {}`, `except Exception: pass`).
4. **Idiomatic Native Flow:** Prefer flat guard clauses, early returns, and native standard-library idioms matching the project's exact language version. Write sparse `WHY`-only comments strictly for non-obvious constraints.

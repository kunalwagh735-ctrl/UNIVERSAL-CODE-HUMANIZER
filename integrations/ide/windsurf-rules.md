# Windsurf Cascade Rules — Universal Code Humanizer
# Place at `.windsurfrules` in your project root.

Apply the Universal Code Humanizer standard to every edit and new file:

- Follow explicit user constraints first (language version, seniority level, zero-dep, minimal diff, locked exports).
- Match existing repository conventions and reuse existing utilities before writing new helpers.
- Strip all syntax-narrating comments, numbered `Step N:` headers, ASCII banners, emojis in comments/logs, and echo docstrings.
- Use concrete domain names instead of `processData`, `handleItem`, `dataManager`, `resultObj`, or `tempVal`.
- Flatten nested conditionals with guard clauses and early returns; drop redundant `else` after `return`/`throw`.
- Avoid single-use interfaces, forwarding wrappers, speculative config flags, and silent `catch` blocks.
- Keep code clean, idiomatic, verified, and free of artificial flaws or debug debris.

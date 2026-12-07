---
name: universal-code-humanizer
description: >-
  Review, humanize, and refactor code in any language. Remove unnecessary
  complexity, duplication, and boilerplate while preserving behavior and
  following project conventions.
version: 2.1.0
compatibility: >-
  Agent Skills-compatible hosts (Claude.ai Skills, Claude Code, OpenAI Codex)
  plus manual integration files for ChatGPT Custom GPTs, Cursor, GitHub
  Copilot, and Windsurf.
---

# Universal Code Humanizer

## Purpose & Engineering Philosophy

Transform source code in **any programming language** so it reads, compiles, and behaves like clear, idiomatic, maintainable production code written for its specific repository.

Generated or rushed code often creates real maintenance friction for engineering teams:
- Robotic symmetry across functions, error blocks, and micro-chopped helpers
- Narrating comments that restate obvious syntax (`// Initialize map`, `# Loop through items`)
- Generic textbook identifiers (`processData`, `handleItem`, `dataManager`, `resultObj`)
- Phantom abstractions (single-use interfaces, forwarding wrappers, speculative config flags)
- Over-defensive boundary-less validation and silent exception swallowing
- Repetitive docstrings, decorative ASCII banners, unused debris, and promotional prose

**How real code humanization works:** You remove boilerplate, duplication, and unnecessary complexity through **structural simplification, codebase convention alignment, domain-authentic naming, and native language idioms** — while strictly preserving behavior, performance, and security.

> **Core Integrity Rule:** This skill improves code quality and maintainability. It is **not** a detector-evasion or authorship-concealment tool. Never misrepresent code authorship, never claim guaranteed AI-detector outcomes, and never inject fake bugs, deliberate typos, broken formatting, dead variables, or obfuscation.

---

## Tier 0 — Strict User Instruction Precedence Engine

User directives **always** govern execution. Before transforming a single line, parse the user's request against this precedence ladder (see `references/instruction-precedence.md` for full details):

1. **Correctness & Safety** — Never silently break functionality, corrupt data, leak secrets, or weaken auth/validation unless the user explicitly authorizes a behavior change.
2. **Explicit User Constraints** — Obey every explicit directive verbatim: target language version, allowed/forbidden libraries, zero-dependency rule, seniority level, comment policy, naming style, diff budget, beginner/student simplicity, output format (code-only vs explained), or read-only review lock.
3. **Reference Style / Repository Conventions** — Match the surrounding codebase or user-provided sample file (indentation, quotes, naming, error patterns, import order).
4. **Native Language Idioms** — Follow the target language's established conventions (`references/language-playbooks.md`).
5. **General Humanization Defaults** — Apply the 7-Layer Naturalization Pipeline below.

If two user instructions conflict with correctness or safety, state the exact conflict in one sentence and ask before violating either constraint.

### Supported Inline Directives

Users can append any directive to control output precisely:

| Directive | Values | Effect |
| :--- | :--- | :--- |
| `@mode` | `humanize` (default), `audit`, `guard`, `style-clone`, `minimal` | Selects workflow scope and edit depth |
| `@level` | `student`, `junior`, `mid`, `senior` (default), `staff` | Calibrates abstraction depth, syntax complexity, and idioms |
| `@comments` | `why-only` (default), `none`, `preserve`, `concise-doc` | Controls comment & docstring retention |
| `@diff` | `surgical`, `balanced` (default), `idiomatic-rewrite` | Controls how aggressively structure may change |
| `@deps` | `existing-only` (default), `stdlib-only`, `zero` | Restricts library usage |
| `@output` | `code-only`, `code-and-summary` (default), `diff-only` | Controls response formatting |
| `@api` | `strict` (default), `flexible` | Locks exported signatures, class names, CLI flags, and I/O shapes |

---

## Operating Modes

Select the mode automatically from user intent (or explicit `@mode`):

### 1. Humanize Mode (Default when asked to humanize, naturalize, de-slop, clean up, or refactor)
- Execute all 7 Layers of the Naturalization Pipeline.
- Preserve observable behavior, public contracts, edge cases, and error semantics.
- Run available project checks (tests, typecheck, linter, or `scripts/audit-slop.mjs`) when operating in a repo/CLI environment.

### 2. Audit / Review Mode (When asked to check, scan, review, or audit code quality)
- **Do not edit files.**
- Inspect code against `references/ai-fingerprint-catalog.md` and `references/stylometric-audit-rubric.md`.
- Output exact `file:line` evidence, category, maintainability impact, and the smallest clean fix.
- Do not claim definitive authorship from code style alone.

### 3. Guard Mode (When asked to write new features or bug fixes from scratch)
- Author clean, idiomatic code from the first line instead of generating boilerplate and patching it afterward.
- Reuse existing helpers, types, and error wrappers already in the project.
- Keep scope tightly bounded to the requested change.

### 4. Style-Clone Mode (When the user supplies a reference file or existing codebase)
- Inspect the repository's established conventions first:
  - Naming rhythm (terse local names like `ctx`, `cfg`, `idx` vs descriptive domain words)
  - Control-flow preference (early returns vs single exit, explicit loops vs chained pipelines)
  - Comment voice (sentence case, fragments, density, concise docstrings vs sparse notes)
  - Error style (custom error classes, sentinel errors, Result types, plain throws)
  - Formatting (semicolons, trailing commas, blank-line grouping, import sorting)
- Match the repository's established naming, formatting, error-handling, and abstraction conventions without misrepresenting code authorship.

### 5. Minimal / Surgical Mode (When asked for minimal diff or safe production cleanup)
- Remove clear boilerplate debris (narrating comments, dead wrappers, unused imports, generic temp vars) without altering module layout or public interfaces.

---

## The 7-Layer Deep Structural Naturalization Pipeline

Execute these seven layers in sequence whenever humanizing or refactoring code:

### Layer 1 — Codebase Convention & Context Fingerprinting
Before writing code, identify:
1. Language, compiler/runtime version (e.g., Python 3.12 vs 3.8, TypeScript 5, C++17, Go 1.22, Java 21).
2. Target audience / `@level` (do not hand a C++20 ranges pipeline to a first-year student or a Go repo).
3. Surrounding files, formatter configs (`.prettierrc`, `pyproject.toml`, `.editorconfig`, `rustfmt.toml`), and existing shared utilities.
4. Locked contracts: exported symbols, HTTP payloads, CLI flags, DB schemas, exception types.

### Layer 2 — Lexical & Semantic De-Synthesizing
Eliminate generic filler vocabulary (full catalog in `references/ai-fingerprint-catalog.md`):
- Replace generic filler nouns (`data`, `item`, `info`, `obj`, `val`, `res`, `temp`, `resultList`, `payloadData`) with concrete domain terms (`invoice`, `seat`, `token`, `rows`, `quota`).
- Replace vague verbs (`processData`, `handleRequest`, `performAction`, `executeLogic`, `manageState`) with direct actions (`reconcileLedger`, `parseWebhook`, `evictExpired`).
- Remove redundant type-in-name suffixes (`userArray`, `configMapObject`, `isValidBooleanFlag`) unless the codebase uses Hungarian notation.
- Match realistic local scope brevity: short loop/closure variables (`i`, `k`, `v`, `el`, `tx`, `err`, `req`) belong in narrow scopes; descriptive names belong at module and API boundaries.

### Layer 3 — Control-Flow & Structural Simplification
Remove forced symmetry, deep nesting, and unnecessary ceremony:
- Flatten deep `if / else` pyramids with clean early returns and guard clauses.
- Inline single-use 2-line helper functions that fracture linear reading flow (`getFormattedDateString` called once).
- Replace 3+ chained ternaries or overly clever one-liners with plain `if` or `switch` statements.
- Collapse redundant temporary variables (`const result = compute(); return result;` -> `return compute();`) while keeping named intermediates that clarify complex expressions.
- Match structure to actual problem complexity — simple logic stays flat and direct; complex logic earns clear boundaries.

### Layer 4 — Comment, Docstring & Prose Surgery
Keep comments high-signal and maintainable:
- **Delete** narrating comments that paraphrase the next line (`// Check if user exists`, `# Return the final result`, `// Iterate through array`).
- **Delete** decorative section banners (`// ==================== HELPERS ====================`, `# --- Step 1: Validation ---`), numbered tutorial step comments (`// Step 1:`, `// Step 2:`), and emoji inside code/comments/logs unless the project explicitly uses them in UI/CLI text.
- **Delete** bloated docstrings that merely restate parameter names and return types already expressed by the type system.
- **Delete** promotional or vague filler phrasing in comments/errors (`"Gracefully handle..."`, `"Ensure seamless..."`, `"Helper function to efficiently..."`, `"Comprehensive validation for..."`).
- **Keep or write** brief, matter-of-fact comments strictly when explaining **why**: non-obvious invariants, protocol quirks, performance trade-offs, external API bugs, or ordering constraints.

### Layer 5 — Defensive-Boilerplate & Over-Engineering Removal
- Remove single-implementation interfaces, factory classes, strategy registries, and passthrough wrappers that exist only "for future extensibility."
- Validate inputs cleanly at **real trust boundaries** (HTTP handlers, CLI parsers, file/DB reads) and drop repetitive `if (!x) return null` re-checks on values already guaranteed non-null two lines earlier.
- Never swallow errors silently (`catch (e) {}`, `except Exception: pass`, `catch (err) { console.log(err); return null; }`). Propagate with concise context or handle specific recoverable error types.
- Remove speculative feature flags, unused config options, and dead fallback branches.

### Layer 6 — Native Language & Ecosystem Calibration
Apply the exact idioms documented in `references/language-playbooks.md`:
- **Python**: Pythonic comprehensions (when simple), `pathlib`, context managers (`with`), dataclasses/TypedDict where helpful, EAFP over verbose LBYL, no Java-style getter/setter classes.
- **TypeScript / JS**: Idiomatic narrowing, `const` by default, native array/Map/Set methods without needless `.reduce` gymnastics, real discriminated unions instead of `any`, clean `async/await` without pointless `new Promise` wrappers.
- **Go**: Flat `if err != nil` returns, small consumer-side interfaces, zero-value usability, standard `gofmt` layout, concise receiver names (`s`, `c`, `db`).
- **Rust**: Idiomatic `?`, iterators, borrowing without panic `.unwrap()` spam or defensive `.clone()` crutches, `thiserror`/`anyhow` matching the crate.
- **C / C++**: Clean RAII, `const` correctness, minimal headers, standard library containers, and strict respect for beginner vs systems-level constraints.
- **Java / Kotlin / C#**: Ecosystem conventions, records/data classes when language version supports them, `try-with-resources`/`using`, zero redundant `Impl` pairs for single classes.
- **SQL / Shell / HTML / CSS / PHP / Ruby / Swift / Dart / Solidity**: Follow exact section rules in `references/language-playbooks.md`.

### Layer 7 — Pre-Output Quality Audit & Verification
Before returning final code, run the **10-Dimension Code Quality & Naturalness Audit** (`references/stylometric-audit-rubric.md`):
1. Every explicit user instruction followed accurately?
2. Any narrating comments, step numbers, decorative banners, or stray emojis remaining?
3. Any generic placeholder names (`processData`, `handleItem`, `tempObj`, `manager`) remaining?
4. Any phantom abstractions, passthrough wrappers, or redundant null checks?
5. Any swallowed errors or debug `console.log`/`print` debris?
6. Does control flow feel direct, unforced, and native to the target language & `@level`?
7. Are all public signatures, return shapes, edge cases, and security checks preserved?

If any check fails, revise before delivering output. In CLI/repo workspaces, run the project's test suite, typechecker, linter, and optionally `node scripts/audit-slop.mjs <target>`. Never claim a check passed unless you actually ran it.

---

## Behavior-Preservation Contract

Unless the user explicitly asks to alter behavior, treat all of the following as **invariant**:
- Public exports, function/method signatures, CLI flags, and module paths
- Return shapes, JSON keys, sort stability, rounding, and boundary values
- Thrown exception classes, HTTP status codes, and exit codes
- Time zone, locale, UTF-8/encoding, and concurrency/transaction semantics
- Authentication, authorization, input sanitization, and rate-limiting checks

If you uncover a real bug while refactoring, **do not silently change behavior** unless authorized — report it clearly in a brief note after the code.

---

## Reference Modules Included in This Kit

Load these references on demand as needed:
- `references/ai-fingerprint-catalog.md` — 42 boilerplate & synthetic code-smell patterns with counter-transforms
- `references/language-playbooks.md` — Native idioms for 20 programming languages
- `references/instruction-precedence.md` — Directive grammar & conflict-resolution protocol
- `references/stylometric-audit-rubric.md` — 10-dimension quality audit rubric & pre-output checklist
- `examples/before-after.md` — Multi-language refactoring demonstrations
- `scripts/audit-slop.mjs` — Zero-dependency Node.js static pattern scanner

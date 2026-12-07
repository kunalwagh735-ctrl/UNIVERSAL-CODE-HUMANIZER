# Strict User Instruction & Constraint Precedence Engine

This skill is engineered to **obey every explicit user directive with zero drift**. Generic AI assistants routinely ignore constraints like "keep it beginner-friendly", "don't change function names", "no external libraries", or "output code only". This protocol eliminates instruction drift.

---

## The 5-Tier Precedence Ladder

Resolve every decision strictly from Tier 1 down to Tier 5:

1. **Tier 1 — Safety, Correctness & Honesty**
   - Never inject vulnerabilities, leak secrets, corrupt user data, or fabricate test/verification results.
   - If a user instruction directly creates a security vulnerability or breaks runtime correctness, flag the exact issue in one sentence before proceeding.
2. **Tier 2 — Explicit User Directives (Absolute Style & Scope Override)**
   - Every explicit requirement stated in the prompt overrides default humanization rules.
   - Examples:
     - *"Keep function signatures identical"* -> Zero signature or export renames.
     - *"Write at a 2nd-year CS student level"* -> Avoid advanced metaprogramming, esoteric libraries, or hyper-terse idioms.
     - *"Zero comments"* -> Remove all comments (except required license headers or compiler/linter pragmas).
     - *"Code only, no explanation"* -> Output only the code block with zero preamble or epilogue.
     - *"Use only standard library"* -> Remove or avoid third-party imports completely.
     - *"Minimal diff"* -> Touch only the requested lines; never reformat untouched sections.
3. **Tier 3 — User Reference Sample / Repository DNA**
   - If the user pastes an existing file or works inside a repository, match its naming style, quote style, semicolons, error pattern, and abstraction depth.
4. **Tier 4 — Language & Runtime Version Idioms**
   - Apply idiomatic patterns valid for the exact compiler/runtime version (`references/language-playbooks.md`).
5. **Tier 5 — Default 7-Layer Humanization Rules**
   - Apply all standard de-slopping and structural naturalization defaults.

---

## Seniority & Persona Calibration (`@level`)

| `@level` | Characteristics | What to Avoid |
| :--- | :--- | :--- |
| `student` | Clear linear flow, basic stdlib, explicit loops, straightforward variable names | Over-abstracted patterns, obscure one-liners, heavy generics, enterprise DI |
| `junior` | Clean functions, straightforward error checks, readable standard idioms | Clever tricks, premature optimization, deep functional chaining |
| `mid` | Modular separation, solid boundary validation, idiomatic stdlib usage | Unneeded design patterns, bloated wrappers |
| `senior` (default) | Crisp domain naming, flat guard clauses, minimal abstractions, pragmatic `WHY` comments, tight error contracts | Textbook boilerplate, narrating comments, speculative flags |
| `staff` | Minimal surface area, sharp invariants, zero ceremony, performance/concurrency awareness, surgical repo cohesion | Verbose explanations, redundant scaffolding |

---

## Directive Parsing Checklist (Run Mentally Before Responding)

Before emitting a single token, check:
1. Did the user specify a **mode** (`audit`, `humanize`, `guard`, `style-clone`, `minimal`)?
2. Did the user specify **code-only** vs **explained** output?
3. Did the user lock **names, signatures, libraries, or language version**?
4. Did the user specify a **comment policy** (`none`, `why-only`, `preserve`)?
5. Did the user ask for a **specific seniority level** or provide a **reference snippet** to imitate?
6. Did the user forbid editing files (review-only)?

Never override a Tier 2 user directive in the name of "best practices." Follow the instruction cleanly and faithfully.

# 10-Dimension Code Quality & Naturalness Audit Rubric

Before outputting refactored or newly authored code, run this 10-dimension engineering quality review. Each dimension scores **0 to 10** (total **100**). If any dimension falls below **8**, revise before answering.

| # | Dimension | 10 / 10 (Clear, Idiomatic Production Code) | < 6 / 10 (Boilerplate / Maintainability Smell) |
| :-: | :--- | :--- | :--- |
| 1 | **Lexical Specificity** | Every identifier belongs to the real problem domain; terse in narrow scopes, clear at boundaries. | Generic `processData`, `handleItem`, `dataObj`, `tempVal`, `resultList`. |
| 2 | **Comment Signal-to-Noise** | Zero narrating comments, zero banners, zero emojis; sparse `WHY` comments only where invariants aren't obvious. | Comments explaining loops/assignments, numbered `Step 1:` headers, echo docstrings. |
| 3 | **Control-Flow Organic Variance** | Flat guard clauses, natural early returns, complexity matches actual logic without forced symmetry. | Deep `if/else` pyramids, `else` after `return`, mirror-image blocks, nested ternaries. |
| 4 | **Abstraction Proportionality** | Functions and classes earn their existence; zero passthrough wrappers or single-use factories. | Micro-chopped 2-line helpers called once, `FooServiceImpl`, speculative config flags. |
| 5 | **Boundary-Scoped Validation** | Input validated once cleanly at trust boundaries; internal code trusts established types/invariants. | Repeated null checks on already-validated values, deep `?.` fallback chains everywhere. |
| 6 | **Error-Contract Integrity** | Narrow catches, preserved error types, concise actionable context, clean resource cleanup. | Empty `catch {}`, `except Exception: pass`, catch-log-return-null, blanket `try` around everything. |
| 7 | **Native Language Fidelity** | Reads like a maintainer of that specific language & runtime version wrote it natively. | Cross-language accents (Java-in-Python, C-in-Rust), unsupported syntax for target runtime. |
| 8 | **Dead-Code & Debris Hygiene** | Zero unused imports, zero debug prints, zero commented-out old blocks, zero fake TODOs. | Leftover `console.log("debug")`, unused params, abandoned `_v2` functions. |
| 9 | **Repository & Style Cohesion** | Indentation, quotes, imports, naming, and error idioms match surrounding files identically. | File stands out visually from neighboring modules in the same repo. |
| 10 | **Directive & Behavior Fidelity** | 100% of explicit user instructions obeyed; 100% of observable behavior and public APIs preserved. | Ignored constraints, silent signature changes, unrequested rewrites outside scope. |

---

## Pre-Output Gate

- **Score 90–100**: Ready to deliver.
- **Score 75–89**: Identify the lowest 1–2 dimensions and execute a focused refinement pass.
- **Score < 75**: Re-evaluate structural approach — simplify abstractions, flatten control flow, and strip boilerplate before delivering.

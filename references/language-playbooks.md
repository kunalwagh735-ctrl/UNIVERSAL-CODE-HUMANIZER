# Multi-Language Native Humanization Playbooks

Apply these language-specific conventions **after** identifying the project's exact runtime/compiler version and formatter. Never cross-pollinate idioms from one language into another (e.g., writing Java-style classes in Python or Go-style error tuples in TypeScript).

---

## 1. Python (3.8 – 3.13)
- **Eliminate AI tells:** Classes with only `__init__` + one method; Java-style `get_x()` / `set_x()`; bare `except Exception as e: print(f"Error: {e}"); return None`; `len(items) > 0` instead of `if items:`; verbose index loops `for i in range(len(xs)):` instead of `enumerate(xs)`; excessive Google-style docstrings on 4-line internal helpers.
- **Native humanization:**
  - Use `pathlib.Path`, context managers (`with`), `collections.Counter` / `defaultdict`, and clean comprehensions (fall back to a plain `for` loop if nested more than once).
  - Match the repo's typing discipline (full `PEP 484` + `dataclass`/`TypedDict` in typed repos; light or no annotations in simple scripts).
  - Respect Python version: only use `match/case` or `X | Y` unions on Python 3.10+.
  - Follow `ruff` / `black` / `flake8` conventions already configured in `pyproject.toml`.

## 2. TypeScript & JavaScript (Node, Browser, React, Next.js)
- **Eliminate AI tells:** Gratuitous `any` or over-engineered recursive generics for simple props; `React.FC` bloat where plain typed functions are standard; `useEffect` syncing derived state that should be computed directly during render; `new Promise((resolve) => ...)` wrapping an async call; `.reduce()` used to build objects when a plain `for...of` or `Object.fromEntries` is clearer; `// Handle click event` comments.
- **Native humanization:**
  - Prefer `const`, narrow union types with `in` / `typeof` / discriminated fields, and keep helper functions flat in module scope.
  - In React: derive state inline, keep event handlers crisp, avoid premature `useMemo`/`useCallback` everywhere unless profiling or referential identity requires it.
  - Respect ESM vs CommonJS, strictness flags in `tsconfig.json`, and existing ESLint/Prettier rules.

## 3. Go (1.18 – 1.24)
- **Eliminate AI tells:** Defining interfaces next to the concrete implementation before a second implementation exists; verbose receiver names (`this`, `self`, `userServiceManager`); wrapping simple logic in unnecessary goroutines/channels; swallowing errors with `_`; overly nested `if err == nil { ... } else { ... }`.
- **Native humanization:**
  - Always invert error checks: `if err != nil { return fmt.Errorf("load config: %w", err) }`.
  - Keep receiver names short and consistent (1–2 chars, e.g., `s`, `db`, `c`).
  - Leverage useful zero values, `defer` right after acquiring resources, and `slices`/`maps` stdlib packages on Go 1.21+.
  - Always conform to `gofmt`.

## 4. Rust
- **Eliminate AI tells:** `.clone()` sprinkled everywhere to silence the borrow checker; `.unwrap()` in library/production paths; over-abstracting with custom traits for a single struct; manual `match` where `?`, `map_or`, or `if let` is idiomatic.
- **Native humanization:**
  - Borrow `&str` / `&[T]` in function parameters instead of forcing `&String` / `&Vec<T>`.
  - Propagate errors cleanly with `?` using the crate's existing error type (`thiserror`, `anyhow`, or custom `enum`).
  - Keep iterator chains readable — break into a `for` loop when mutating multiple variables or handling fallible steps clearly.

## 5. C & C++ (C99/C11, C++11 – C++23)
- **Eliminate AI tells:** Dumping `<bits/stdc++.h>` or `using namespace std;` in headers; replacing simple beginner/embedded C with heavy C++20 templates/ranges; raw `new`/`delete` in modern C++ where `std::unique_ptr` or stack values fit; redundant `std::endl` flushing in tight loops (`'\n'` is idiomatic).
- **Native humanization:**
  - Match the exact standard (`-std=c11`, `-std=c++17`, etc.) and student vs systems constraints.
  - In C++: prefer RAII, `const` references, `std::string_view` (C++17+), and clean ownership.
  - In C: check return codes consistently, pair every `malloc`/`fopen` with explicit cleanup (or single `goto cleanup;` label for multi-resource functions), and keep pointer arithmetic crystal clear.

## 6. Java (8 – 21) & Kotlin
- **Eliminate AI tells:** `FooService` + `FooServiceImpl` pairs with one implementation; verbose `Optional.ofNullable(x).map(...).orElse(...)` replacing a plain null check; giant `Stream` chains with side effects; empty `catch (Exception e) { e.printStackTrace(); }`.
- **Native humanization:**
  - Java 17+: use `record`, `switch` expressions, and `try-with-resources`; respect Java 8/11 when targeting older JVMs.
  - Kotlin: use data classes, `?.let` sparingly (prefer `if (x != null)` when cleaner), expression bodies for one-liners, and explicit nullability contracts.

## 7. C# / .NET
- **Eliminate AI tells:** Unnecessary `IThingRepository` + `ThingRepository` layers in small scripts; `.Result`/`.Wait()` blocking on `Task`s; catching `Exception` and returning `null`.
- **Native humanization:**
  - Use `async`/`await` end-to-end with `CancellationToken` propagation when the codebase uses it, `using` declarations, file-scoped namespaces (C# 10+), pattern matching, and LINQ without convoluted nested queries.

## 8. PHP (8.x) & Ruby
- **PHP:** Use strict types (`declare(strict_types=1);` if repo uses it), constructor property promotion (PHP 8+), typed properties/returns, and framework conventions (Laravel/Symfony) without inventing duplicate service wrappers.
- **Ruby:** Prefer expressive enumerable methods (`select`, `map`, `any?`), guard clauses (`return unless ...`), concise blocks, and Rails/PORO conventions without heavy enterprise factory hierarchies.

## 9. Swift & Dart / Flutter
- **Swift:** Use `guard let` for early exits, value types (`struct`) by default, concise trailing closures, and native `async/await` without callback pyramids.
- **Dart / Flutter:** Use `const` constructors where appropriate, concise widget extraction only when readability or rebuild boundaries benefit, and avoid deeply nested `Builder` wrappers.

## 10. SQL (PostgreSQL, MySQL, SQLite, MSSQL)
- **Eliminate AI tells:** Deeply nested correlated subqueries when a clean CTE or `JOIN` reads better; `SELECT *` in production queries; redundant `DISTINCT` hiding bad joins; excessive inline comments explaining `WHERE` clauses.
- **Native humanization:**
  - Use clear table aliases (`o` for `orders`, `c` for `customers` — never `t1`, `t2`, `t3`).
  - Preserve NULL semantics, transaction isolation, index usage, and migration reversibility.
  - Parameterize every dynamic input — never interpolate strings into SQL.

## 11. Shell (Bash / Zsh) & PowerShell
- **Bash:** Start scripts with `set -euo pipefail` when appropriate, double-quote every variable expansion (`"$file"`), avoid `cat file | grep` (UUOC), check command existence cleanly, and make destructive paths explicit.
- **PowerShell:** Use approved Verb-Noun naming (`Get-`, `Set-`, `Invoke-`), `CmdletBinding()`, proper error action handling, and pipeline objects instead of string-parsing text output.

## 12. HTML, CSS & Tailwind
- **Eliminate AI tells:** `<div>` soup with click handlers instead of `<button>`/`<a>`; redundant wrapper `<div>`s; hardcoded pixel widths that break responsive layouts; arbitrary inline styles overriding utility classes.
- **Native humanization:**
  - Semantic landmarks (`<header>`, `<nav>`, `<main>`, `<section>`, `<article>`), native interactive controls, clean CSS custom properties or disciplined Tailwind utilities matching existing design tokens.

## 13. Solidity, R, MATLAB, Julia & Infra (Docker / YAML / Terraform)
- **Solidity:** Strict checks-effects-interactions order, custom errors (`error InsufficientBalance();` on 0.8.4+), zero gas-wasting redundant storage reads, clear NatSpec only on public/external entrypoints.
- **R / MATLAB / Julia:** Vectorize cleanly where native; avoid slow element-by-element loops when vectorized ops are clearer; match scientific domain variable names (`dt`, `alpha`, `sigma`).
- **Docker / YAML / CI:** Multi-stage builds with pinned base versions, minimal layers, no dead environment variables, no speculative unused jobs.

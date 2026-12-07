# Synthetic Pattern & Boilerplate Catalog

This catalog documents **42 structural, lexical, comment, architectural, and formatting smells** frequently introduced in generated or rushed code. Use it as a diagnostic checklist during **Audit** and **Humanize** passes to improve clarity and maintainability — not to conceal authorship or evade detection tools.

---

## Category A — Lexical & Naming Uniformity (8 Patterns)

| ID | Pattern | Maintainability Impact | Clean Counter-Transform |
| :--- | :--- | :--- | :--- |
| **A1** | Generic action verbs (`processData`, `handleItem`, `performTask`, `executeLogic`) | LLMs default to domain-free verbs when summarizing intent | Rename to concrete domain verbs: `reconcilePayments`, `parseHeader`, `evictStaleSessions` |
| **A2** | Generic filler nouns (`data`, `info`, `obj`, `val`, `resultObj`, `itemList`) | High lexical uniformity across unrelated functions | Use exact domain entities: `invoice`, `seat`, `row`, `token`, `metrics` |
| **A3** | Redundant type suffixes (`userListArray`, `configMapObj`, `isActiveBoolFlag`) | Echoes type annotations in identifier names | Drop type suffixes: `users`, `config`, `active` |
| **A4** | Over-literal verbose names (`calculateTotalPriceIncludingTaxAndDiscount`) | Encodes the whole body inside the symbol name | Concise, clear domain name: `netTotal` or `priceWithTax` |
| **A5** | Parallel clone naming (`parseV2`, `handleNew`, `helperFinal`, `utilsImproved`) | Leftover iterative generation artifacts | Evolve the canonical symbol in place; remove dead siblings |
| **A6** | Uniformly verbose loop variables in tiny scopes (`for (const currentUserItem of userItems)`) | Humans use compact names inside 3-line loops | Use crisp scoped names (`for (const user of users)` or `for (const u of users)` when idiomatic) |
| **A7** | Textbook placeholder names left in production (`foo`, `bar`, `myVar`, `sampleData`, `exampleUser`) | Copied from generic prompt templates | Replace with real domain identifiers |
| **A8** | Enterprise buzzword class names (`DataProcessorManagerService`, `UniversalHandlerFactory`) | Inflated abstraction vocabulary | Name after the concrete responsibility (`OrderImporter`, `WebhookRouter`) |

---

## Category B — Comment, Docstring & Prose Signatures (9 Signals)

| ID | Synthetic Signal | Why It Flags | Natural Counter-Transform |
| :--- | :--- | :--- | :--- |
| **B1** | Syntax-narrating comments (`// Initialize variables`, `# Loop through items`, `// Return result`) | #1 signature of LLM code generation | Delete completely; let clear code speak |
| **B2** | Numbered tutorial step comments (`// Step 1: Validate input`, `// Step 2: Fetch user`) | Mirrors LLM chain-of-thought planning | Delete step headers; separate logical phases with single blank lines |
| **B3** | Decorative ASCII divider banners (`// ============ HELPERS ============`) | Unnatural visual padding absent in modern repos | Remove banners; split into real modules only if file cohesion warrants it |
| **B4** | Emoji inside comments, log lines, or CLI errors (`// 🚀 Fast path`, `console.log("✅ Done!")`) | Heavy hallmark of chat-generated code | Strip emojis unless the existing project explicitly uses them in UI/CLI output |
| **B5** | Echo docstrings (`/** Gets the user by ID. @param id The user ID. @returns The user. */`) | Repeats the TypeScript/Python/Java signature word for word | Delete redundant docstrings; keep docs only for public APIs with non-obvious contracts |
| **B6** | Promotional / LLM-tone prose (`"Gracefully handle"`, `"Seamlessly integrate"`, `"Robustly ensures"`, `"Leverage"`) | Characteristic LLM diction rarely written by maintainers | Rewrite in plain engineering prose or delete if unnecessary |
| **B7** | Uniform comment cadence (exact 1 comment above every 3-5 lines) | Adds visual noise and goes stale quickly during edits | Keep comments sparse and strictly `WHY`-oriented (invariants, workarounds, bug links) |
| **B8** | Hedging or self-referential comments (`// Assuming input is valid`, `// You can customize this later`, `// Added error handling here`) | Written to the prompt author instead of future maintainers | Delete conversational comments; encode real assumptions as assertions or types |
| **B9** | Fake TODOs (`// TODO: Add more features later`, `// TODO: Optimize if needed`) | Speculative noise without a ticket or concrete defect | Remove unactionable TODOs |

---

## Category C — Control Flow & Structural Symmetry (8 Signals)

| ID | Synthetic Signal | Why It Flags | Natural Counter-Transform |
| :--- | :--- | :--- | :--- |
| **C1** | Deep arrow-shaped `if / else` nesting | Generated top-down without inverting preconditions | Invert preconditions into flat early returns / guard clauses |
| **C2** | Artificial `else` after `return` / `throw` / `continue` | Textbook branching symmetry | Remove redundant `else` wrapper and unindent body |
| **C3** | Single-use micro-helper fragmentation (6 tiny 2-line helpers called once in one file) | Mimics "clean code" checklists mechanically | Inline trivial one-off helpers so control flow reads linearly |
| **C4** | Mirror-image function blocks with identical 4-part structure across every file | Low structural entropy | Let each function take the simplest shape its logic actually needs |
| **C5** | Pointless temporary return variables (`const output = transform(x); return output;`) | Unnecessary verbosity | Return directly (`return transform(x);`) unless naming clarifies a complex expression or aids debugging |
| **C6** | Boolean-to-boolean branching (`if (cond) { return true; } else { return false; }`) | Redundant control structure | Return the boolean expression directly (`return cond;`) |
| **C7** | Chained 3+ nested ternaries or dense `.reduce` pipelines replacing simple loops | Clever compression that harms maintainability | Use a plain `if`/`switch` or clear `for...of` / list loop |
| **C8** | Unnecessary `async`/`await` or `new Promise` wrappers around synchronous or already-async calls | Boilerplate async ceremony | Return promises directly or make the function synchronous |

---

## Category D — Abstraction & Architecture Bloat (6 Signals)

| ID | Synthetic Signal | Why It Flags | Natural Counter-Transform |
| :--- | :--- | :--- | :--- |
| **D1** | Single-implementation interface + `Impl` class (`UserService` / `UserServiceImpl`) | Speculative enterprise boilerplate | Collapse to one concrete class/module unless multiple implementations or DI boundaries exist |
| **D2** | Passthrough wrapper functions (`function getUser(id) { return repo.findById(id); }`) | Adds indirection with zero behavior or boundary enforcement | Call the underlying function directly unless encapsulating a genuine module boundary |
| **D3** | Class used purely as a namespace for static methods (`class StringUtils { static trim... }`) | Unidiomatic in Python, TS/JS, Go, Rust | Export plain module-level functions |
| **D4** | Speculative options objects / unused feature flags (`options = { enableCache: false, retryCount: 0, customLogger: null }`) | Anticipates unrequested requirements | Keep only parameters actually used by callers |
| **D5** | Reinventing standard library or existing repo helpers (custom email regex, hand-rolled date parser, duplicate debounce) | Ignores existing repository utilities | Reuse standard library or existing project helpers |
| **D6** | Custom mini-frameworks / plugin registries for 2 static branches | Severe over-engineering | Replace with a direct `switch` or small lookup map |

---

## Category E — Error Handling & Defensive Inflation (6 Signals)

| ID | Synthetic Signal | Why It Flags | Natural Counter-Transform |
| :--- | :--- | :--- | :--- |
| **E1** | Silent exception swallowing (`catch (e) {}`, `except Exception: pass`) | Hides real faults and corrupts state | Narrow the caught error type, recover intentionally, or let it propagate |
| **E2** | Catch-log-return-null antipattern (`catch (err) { console.error(err); return null; }`) | Turns unexpected failures into misleading empty values | Propagate error or return the codebase's established Result/error contract |
| **E3** | Wrapping every function body in blanket `try / catch` | Defensive noise obscuring real failure boundaries | Catch only at real boundaries (I/O, network, parse, top-level handler) |
| **E4** | Redundant repeated null/type checks after validation or inside strongly typed functions | Ignores type guarantees and earlier guards | Validate once at entry boundary; trust invariants internally |
| **E5** | Long `getattr` / optional-chaining fallback pyramids (`a?.b?.c?.d ?? fallback ?? ''`) | Compensates for unmodeled data shape | Define/validate the contract cleanly at the boundary |
| **E6** | Generic prose error messages (`"An unexpected error occurred while processing your request"`) | Strips operational debugging context | Include concise, safe operational context (operation + entity key, never secrets) |

---

## Category F — Formatting, Imports & Debris (5 Signals)

| ID | Synthetic Signal | Why It Flags | Natural Counter-Transform |
| :--- | :--- | :--- | :--- |
| **F1** | Unused imports, variables, parameters, or dead branches | Leftover from iterative generation | Delete after verifying no dynamic/reflection references exist |
| **F2** | Stray debug output (`console.log("DEBUG:", x)`, `print("Here 1")`, `fmt.Println("test")`) | Temporary scaffolding | Remove unless part of intentional structured logging |
| **F3** | Commented-out old implementations left alongside new code | Unclean diff debris | Remove dead commented blocks (git holds history) |
| **F4** | Mixed formatting conventions within the same file (semicolons, quotes, indent width) | Violates repo formatter | Conform strictly to the project's formatter (Prettier, Ruff, gofmt, rustfmt, clang-format) |
| **F5** | Over-padded or zero blank lines throughout long functions | Uniform visual wall of text | Group related statements with single blank lines naturally |

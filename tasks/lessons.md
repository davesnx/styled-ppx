# Lessons

- Before locking a reported parser behavior in as the intended syntax, confirm whether the project wants acceptance or rejection. For declaration lists here, missing semicolons before nested blocks are intended to work, so regressions should be fixed rather than codified as strict failures.
- Prefer structural lexer state like a mode stack over ad-hoc restoration fields such as `root_mode`; keep context modeling close to the real nesting semantics.
- Sedlex `mark/backtrack` is fragile for deep ambiguity lookahead when helper lexers also use lookahead. For this parser, buffered raw tokens are a safer way to resolve declaration-vs-selector ambiguity than nested backtracking or source rescanning.
- Name internal abstractions for their semantic role, not just their implementation level. `unclassified_*` communicates the staged lexer design better than `raw_*`.
- After changing declaration-vs-selector ambiguity, explicitly verify type selectors followed by pseudo classes/functions inside declaration blocks. Missing-semicolon recovery can accidentally reclassify `body:hover ...` or `body:has(...) ...` as declarations, so run parser coverage and a full build/runtime compile before calling it done.
- Always have test passing.
- When hardening metadata like `runtime_module_path`, do not stop at the nearest compile-time check. Follow the value all the way through codegen and shared runtimes, and prove that every referenced runtime module actually exists or is generated for every supported target.

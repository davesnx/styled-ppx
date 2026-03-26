# Parser regression plan

- [x] Review existing parser/ppx coverage and reproduce the reported failures.
- [x] Fix declaration-list mode so bare descendant selectors like `svg path` lex correctly.
- [x] Fix declaration-list mode so declarations can follow nested blocks in the same rule list.
- [x] Add regression coverage in parser and ppx tests for the supported patterns.
- [x] Run targeted parser and css-support test suites and record the results.
- [x] Keep declarations before following nested rules strict so missing semicolons still fail instead of relying on lexer heuristics.

## Review

- Root-cause: declaration-list mode was losing descendant-selector whitespace after a bare type selector because property detection needed non-destructive lookahead.
- Root-cause: closing `}` always reset the lexer to `Toplevel`, which broke declarations that followed nested blocks inside declaration lists.
- Fix: replace `root_mode` with a real mode stack and replace source-string rescanning with a buffered raw-token queue for declaration-block ambiguity.
- Naming: rename the buffering layer from `raw_*` to `unclassified_*` so it reads as "tokenized but not yet context-classified".
- Readability: tighten helper names around lookahead (`make_unclassified_reader`, `identifier_starts_property`, `peek_next_significant_unclassified`) so the buffering flow reads closer to intent.
- Coverage: added lexer regressions for `svg path` and `svg *`, parser render regressions for descendant selectors and declarations after nested blocks, and native transform regressions for declaration-list behavior.
- Validation: `make test-parser`, `make test-ppx-native`, and `make test-css-support` passed.

## Missing semicolon cram regression

- [x] Review the reported missing-semicolon-before-nested-block examples and existing css-support cram patterns.
- [x] Add a css-support cram test that captures the missing-semicolon failures as parser/ppx errors.
- [x] Run the relevant css-support test command(s) and update expected output until the new cram test passes.

## Review

- Added `packages/ppx/test/css-support/missing-semicolon-before-nested-block.t/input.re` with nine declaration-list snippets derived from the monorepo report.
- Captured the current failure surface in `packages/ppx/test/css-support/missing-semicolon-before-nested-block.t/run.t` via `dune build` and `dune describe pp`.
- Validation: `dune test ./packages/ppx/test/css-support/missing-semicolon-before-nested-block.t` and `make test-css-support` passed.

## Missing semicolon support

- [x] Revisit the earlier assumption and inspect where declaration-list parsing rejects missing semicolons before nested blocks.
- [x] Update the lexer/parser boundary so declarations can be followed by nested selectors or nested `@media` blocks without an explicit `;`.
- [x] Convert the new cram regression from expected failures to expected successful transforms.
- [x] Run targeted parser, native transform, and css-support suites; then record the results.

## Review

- Fix: keep declaration-property detection intact for selector pseudos, but treat top-level `& ... {}` and `@media ... {}` after a value as implicit declaration terminators.
- Implementation: `packages/parser/lib/Lexer.re` now injects a virtual `SEMI_COLON` in `Declaration_value` mode when a nested `&` selector or nested at-rule block starts, and `identifier_starts_property` now accepts that same pattern during the initial ambiguity check.
- Coverage: added lexer assertions in `packages/parser/test/Lexer_test.re`, render regressions in `packages/parser/test/Render_test.t`, native transform regressions in `packages/ppx/test/native/Transform_test.ml`, and converted `packages/ppx/test/css-support/missing-semicolon-before-nested-block.t/run.t` to successful PPX output.
- Validation: `make test-parser`, `make test-ppx-native`, `dune test ./packages/ppx/test/css-support/missing-semicolon-before-nested-block.t`, and `make test-css-support` passed.

## Additional nested selector starts

- [x] Inspect current behavior for missing semicolons before `.foo`, `#bar`, and other bare nested selectors.
- [x] Extend lexer support so declaration values can be followed by additional nested selector starts without a semicolon.
- [x] Add/update parser, native transform, and cram regressions for the newly supported selector starts.
- [x] Run targeted and relevant full test suites, then record results.

## Review

- Extended the implicit declaration terminator logic to support `.class` and `#id` selector starts, while intentionally keeping bare type selectors out to avoid destabilizing existing selector/media parsing.
- Added lexer coverage for class/id starts in `packages/parser/test/Lexer_test.re`, parser render coverage in `packages/parser/test/Render_test.t`, native transform coverage in `packages/ppx/test/native/Transform_test.ml`, and PPX cram coverage in `packages/ppx/test/css-support/missing-semicolon-before-nested-block.t`.
- Validation: `make test-parser`, `make test-ppx-native`, `dune test ./packages/ppx/test/css-support/missing-semicolon-before-nested-block.t`, and `opam exec -- dune build -j 1 @test-css-support` passed. `make test-css-support` hit an environment fork/thread limit, so I reran the same alias single-threaded.

## Bare type selectors

- [x] Extend the missing-semicolon support to bare type selectors like `div {}` and descendant selectors like `svg path {}`.
- [x] Keep declaration parsing stable for multi-token values like `font: x-small Arial, sans-serif;` and `border-bottom: 1px solid black`.
- [x] Add regression coverage in parser, native transform, and css-support suites.
- [x] Re-run the affected test suites and record the results.

## Review

- Fix: the declaration-property ambiguity logic now distinguishes two cases: declaration-list implicit semicolon insertion during normal lexing, and one-shot property detection for initial declaration-vs-selector disambiguation. The latter now uses an internal single-reader scan to avoid corrupting lookahead state.
- Heuristic: bare type-selector starts are allowed after a single ident-like top-level value token (for cases like `color: red` or `display: flex`) while ambiguous multi-token values keep waiting for an unambiguous nested-selector cue like `&`, `.`, `#`, or `@media`.
- Compatibility: this preserves cases like `font: x-small Arial, sans-serif;` and `border-bottom: 1px solid black` while accepting `div {}`, `svg path {}`, `.child {}`, `#child {}`, `&... {}`, and nested `@media` without a trailing semicolon.
- Validation: `make test-parser`, `make test-ppx-native`, `dune test ./packages/ppx/test/css-support/missing-semicolon-before-nested-block.t`, and `opam exec -- dune build -j 1 @test-css-support` passed.

## Selector pseudo regression

- [x] Reproduce and pin down why declaration-block ambiguity now treats selector pseudos as property values.
- [x] Tighten the lexer ambiguity check without regressing the missing-semicolon recovery work.
- [x] Add parser regression coverage for nested selectors that start with a type selector plus pseudo chain.
- [x] Rebuild the affected parser/runtime targets and record the results.

## Review

- Root-cause: `packages/parser/lib/Lexer.re` let the initial declaration-vs-selector ambiguity probe treat `body:has(...)` and `body:hover ...` as if the text after the first `:` were a declaration value followed by a nested selector, so later selector continuations made the whole construct look like a property.
- Fix: keep the existing missing-semicolon recovery, but track when the very first post-colon token is a selector pseudo prefix and suppress implicit nested-selector recovery for that ambiguity path.
- Coverage: added declaration-block lexer regressions for `body:hover main` and `body:has(video, audio), body:has(video):has(audio)` in `packages/parser/test/Lexer_test.re`, plus a render regression for `body:hover main` in `packages/parser/test/Render_test.t`.
- Validation: `opam exec -- make test-parser`, `opam exec -- dune build --promote-install-files --root .`, and `opam exec -- make test-runtime` passed.

## Admin-support cram regressions

- [x] Classify the monorepo report into real styled-ppx issues versus downstream API adaptation issues.
- [x] Add or update css-support cram coverage for the genuine styled-ppx regressions.
- [x] Run `dune build`/`dune test` for the new cram coverage and the relevant css-support alias.

## Review

- Scope: treated border-side shorthand lowering, shadow-array interpolation, and `calc(100vh +/- $(topMenuHeight))` as real styled-ppx/runtime coverage gaps; left out `CSS.styles` consumer mismatches, `mapSome` call-site errors, unused-open warnings, and string-vs-color downstream typing issues because those are API adaptation problems rather than PPX regressions.
- Coverage: added `packages/ppx/test/css-support/admin-support-regressions.t/input.re` with exact admin-support-style `%css` snippets for `border-top`, `border-bottom`, `border-left`, `box-shadow` alias arrays, and `height: calc(...)` interpolation.
- Assertions: added `packages/ppx/test/css-support/admin-support-regressions.t/run.t` to compile the sample against `styled-ppx.native` and snapshot the lowered PPX output for the reported shapes.
- Validation: `opam exec -- dune test ./packages/ppx/test/css-support/admin-support-regressions.t` and `opam exec -- dune build -j 1 @test-css-support` passed.

## Module path validation

- [x] Inspect the `[%module_path]` expansion and the `[%spec_module]` runtime path emission.
- [x] Make `[%module_path]` emit a local module binding so referenced modules must resolve at type-check time.
- [x] Wire `[%spec_module]` runtime-module-path generation through the validated `[%module_path]` path when possible.
- [x] Add regression coverage for the generated output and the compile-time failure mode.
- [x] Run the relevant css-grammar test targets and record the results.

## Review

- Fix: `[%module_path]` in `packages/css-grammar/ppx/Css_grammar_ppx.re` now expands to `let module _ = ... in "..."`, so real module paths are checked by the type-checker instead of being turned into unchecked strings.
- Scope: `packages/css-grammar/ppx/Generate.re` now keeps `runtime_module_path` as plain metadata strings again so `styled-ppx.css-grammar-parser` stays upstream of the runtime libraries; the real module existence checks need to happen in dedicated runtime-facing validation rather than by introducing a library cycle.
- Coverage: added `packages/css-grammar/test/snapshots/module-path.t/input.ml`, `packages/css-grammar/test/snapshots/module-path.t/valid.ml`, `packages/css-grammar/test/snapshots/module-path.t/invalid.ml`, and `packages/css-grammar/test/snapshots/module-path.t/run.t` to snapshot the emitted `let module _ = ...` form and prove missing modules now fail compilation.
- Validation: `opam exec -- dune build @test-css-grammar @test-css-grammar-snapshot`, `opam exec -- dune build @test-runtime`, and `opam exec -- dune build -j 1 @test-ppx-native @test-css-support` passed.

## Witness/runtime audit

- [x] Audit `%spec_module` witnesses in `Parser.ml` against actual runtime modules and codegen usage.
- [x] Make generated `%spec_module` modules emit real `to_string` functions instead of placeholders.
- [x] Choose the cross-runtime strategy for missing `Css_types.*` witnesses.
- [x] Implement runtime-side witness coverage without breaking Melange/ReScript shared code.
- [x] Add a compile-time audit so all witness paths are proven resolvable.

## Review

- Audit: `Parser.ml` currently references hundreds of `Css_types.*` witness modules that still do not exist as runtime modules, so existence-only checks on the parser side are not enough to make the system safe.
- Groundwork: `packages/css-grammar/lib/Parser.ml` now exposes real primitive/string serializers and packed-rule `to_string_from_ast`, and `packages/css-grammar/ppx/Generate.re` now generates actual `to_string` implementations for `%spec_module` modules instead of the old `TODO: to_string` placeholder.
- Strategy: generate a shared witness section directly into `packages/runtime/native/shared/Css_types.ml` from `Parser.ml`, so native, Melange, and ReScript all consume the same plain-source runtime modules without introducing a dependency on `Css_grammar.Parser`.
- Generator: added `scripts/generate_css_types_witnesses.py`, which expands all registry-backed `%spec_module` modules through `as_standalone`, reuses the generated `to_string` bodies, injects the parser type/helper block into a hidden `Witness_generated` module, and emits public wrappers or conservative aliases for every missing `Css_types.*` witness.
- Coverage: the script also generates `packages/runtime/test/Css_types_witness_audit.ml`, which packages every witness as a `(module Witness)` first-class module so the runtime test build fails if any `Css_types.X` module is missing or lacks `type t`/`toString`.
- Validation: `python3 scripts/generate_css_types_witnesses.py`, `opam exec -- dune build @test-runtime`, `opam exec -- dune build @test-css-grammar @test-css-grammar-snapshot`, `opam exec -- dune build -j 1 @test-ppx-native @test-css-support`, and `opam exec -- dune build packages/runtime/melange/CSS.ml packages/runtime/rescript/Css_types.ml` passed.

## Missing semicolon after interpolation

- [x] Reproduce the `Faq_Css` melange failure and inspect the generated PPX output.
- [x] Fix the missing-semicolon recovery so declaration values can end with interpolations before nested selectors or nested `@media` blocks.
- [x] Add lexer, render, native transform, and css-support regressions for the interpolation-ending cases.
- [x] Run the relevant parser and PPX test suites and re-check the monorepo-shaped expansion.

## Review

- Root-cause: `packages/parser/lib/Lexer.re` let declaration-value implicit-semicolon recovery treat a leading interpolation as the start of a nested selector prelude. In `border-bottom: 1px solid $(borderColor)` followed by `&:last-child`, that inserted the virtual `;` before `$(borderColor)`, so the PPX dropped the interpolated color from the declaration and glued it onto the selector, which then surfaced downstream as a misleading melange type error at line 1.
- Fix: `declaration_value_starts_nested_block` now refuses to start the implicit nested-block recovery on `INTERPOLATION(_)`, so the interpolation is consumed as part of the declaration value and the virtual `;` is inserted only when the following real nested selector or `@media` token appears.
- Coverage: added lexer regressions in `packages/parser/test/Lexer_test.re`, render regressions in `packages/parser/test/Render_test.t`, native transform regressions in `packages/ppx/test/native/Transform_test.ml`, and `%cx` cram regressions in `packages/ppx/test/css-support/missing-semicolon-before-nested-block.t` for both nested selector and nested `@media` cases after interpolated values.
- Validation: `opam exec -- make test-parser`, `opam exec -- make test-ppx-native`, `opam exec -- dune test ./packages/ppx/test/css-support/missing-semicolon-before-nested-block.t`, and `opam exec -- dune build -j 1 @test-css-support` passed.
- Monorepo check: `opam exec -- dune exec standalone -- --impl /home/me/monorepo/frontend/packages/static/universal/native/src/components/Faq_Css.ml ...` now expands `let item theme = ... CSS.borderBottom(..., borderColor) ... CSS.selectorMany([|{js|&:last-child|js}|], ...)` instead of the broken `CSS.unsafe("borderBottom", "1px solid")` plus selector concatenation.

## CSS syntax docs

- [x] Inspect the existing website docs structure and related selector/media/interpolation pages.
- [x] Draft a dedicated syntax guide covering stylesheet mode, declaration-block mode, `%css`, selectors, nesting, `&`, interpolation, and edge cases.
- [x] Add the new reference page and update nearby selector docs for consistency.
- [x] Try a website build and record any environment limitation.

## Review

- Added `packages/website/pages/reference/syntax.mdx` as a dedicated syntax reference that explains the three string parsing modes: declaration blocks for `%cx`, `%cx2`, and `%styled.tag`; stylesheets for `%styled.global`; and single-declaration mode for `%css`.
- Expanded the guide with selector and nesting behavior, including `&`, bare descendant selectors, combinators, attribute selectors, pseudo classes/elements, selector interpolation, nested at-rules, and interpolation caveats.
- Updated `packages/website/pages/reference/selectors.mdx` to remove outdated guidance that required `&` for every nested selector and incorrectly warned against deeper nesting, then linked it to the new syntax page.
- Added the page to the website navigation in `packages/website/pages/reference/_meta.ts`.
- Validation attempt: `npm run build` in `packages/website` initially could not run because `next` was not installed in this environment (`sh: 1: next: not found`).

## Website docs build verification

- [x] Inspect the website package manager setup and install the missing JS dependencies.
- [x] Fix the website build issue uncovered during verification.
- [x] Re-run the website build and record the result.

## Review

- Installed the website dependencies with `npm ci` in `packages/website`, which restored the local `next` binary needed for docs validation.
- Fixed a pre-existing typo in `packages/website/next.config.mjs` that referenced `packages/editors/vscode/syntaxes/css.styled-ppx.json`; the actual file is `packages/editors/vscode/syntaxes/css-styled-ppx.json`.
- Validation: `npm run build` in `packages/website` now succeeds and includes the new `/reference/syntax` page in the generated output.
- Residual warnings: Next reported an existing import warning in `packages/website/src/components/banner.tsx` because `renderComponent` is not exported from `packages/website/src/git-url`, and Browserslist warned that `caniuse-lite` is outdated.

## Shared runtime platform-annotation evaluation

- [x] Inspect the current `packages/runtime/native/shared` -> Melange/ReScript copy pipeline and runtime-specific build entries.
- [x] Check how `server-reason-react.browser_ppx` implements `[@platform native]` / `[@platform js]` and what flags each build would need.
- [x] Validate viability against the current native, Melange, and ReScript toolchains, then record the recommendation.

## Review

- Current shape: `packages/runtime/melange/dune` copies `../native/shared/**[!.pp].ml` into the Melange library and `packages/runtime/rescript/dune` copies selected `.ml` files plus emits a tiny `bsconfig.json`/`package.json`; neither runtime currently preprocesses shared files with `server-reason-react.browser_ppx`.
- `server-reason-react.browser_ppx` defaults to native mode and only switches to JS mode when invoked with `-js`; its `Preprocess` pass drops `[@platform native]` blocks in JS mode and `[@platform js]` blocks in native mode.
- Native viability: a temp dune library with `module[@platform js] ... Nonexistent ...` fails without browser_ppx and succeeds with `(preprocess (pps server-reason-react.browser_ppx))`, so paired platform blocks are viable for native only after wiring the PPX into `packages/runtime/native/dune`.
- Melange viability: a temp `(modes melange)` library with `module[@platform native] ... Unix.getpid ...` fails under the current-style `melange.ppx`-only preprocess and succeeds once `server-reason-react.browser_ppx -js` is added, so the copy strategy can keep working there with a dune preprocess change.
- ReScript viability: the shared-file syntax has to be OCaml item attributes (`module[@platform native]`, not leading `[@platform native] module ...`), but the bigger blocker is tooling: ReScript source compilation rejects the raw native-only module without preprocessing, and trying to run the installed `browser_ppx` as a ReScript PPX fails with an AST/protocol mismatch (`unknown version of OCaml with magic number 'Caml1999M022'`).
- Recommendation direction: `[@platform native]` is reasonable as a native+Melange bridge or migration aid, but the current ReScript pipeline would need a different preprocessing stage (pre-stripped generated files, or a ReScript-compatible port/wrapper) before it can be a repo-wide primary architecture.

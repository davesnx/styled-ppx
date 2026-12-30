# blocks-proto: interpolation cases

Worktree: `/home/me/workplace/davesnx/styled-ppx/.workplace/worktrees/blocks-proto` (uncommitted; includes step 1, the class collision check, and the library-order step). No git writes. "Main" means 2e34b334: the binaries in the main checkout's `_build` (`standalone.exe`, `generate.exe`) and `git show HEAD:` for source.

## Summary

- **Every interpolation form main supports behaves the same with blocks.** I checked 25 element values in Chromium against main (merges, parent/child, `& > *`, `& .child`, two modules, function blocks, references), and all 25 are equal.
- **Main's merge rule is unchanged:** when two blocks set the same property through different variables, the sheet order decides (not the merge order); when they share a variable, the later inline value wins.
- **Differences:**
  - Class names: one class per block, no label.
  - Variable names: no readable prefix.
  - For nested selectors and at-rules, the variable hash changes, because the seed includes the selector context.
  - One `[@css]` string per block.
- **One case was wrong on main and stayed wrong:** `.$(b)`, where `b` holds two blocks (branch arms), silently took the last arm. I applied the fix: an error in the ppx for local references, and in `generate` for cross-module references.
- **New tests:**
  - `packages/ppx/test/css-support/interpolation-cases.t`: native render, native sheet, Melange sheet (`diff` is empty), Melange JS, and styled components.
  - `packages/ppx/test/css-support/interpolation-errors.t`.
  - `packages/generate/test/sentinel-multi-class.t` updated: it pinned the atom chain, and now expects the new error.
- **Final checks:** `dune build --root .` exit 0, `dune test --root .` exit 0, `dune build --root . @fmt` exit 0.

## How a value interpolation works (both versions)

- **Rule:** the ppx replaces `$(expr)` in a declaration value with `var(--NAME)`. The class's rule reads the variable.
- **Call:** the `CSS.make` call gets `("--NAME", <Module>.toString(expr))`.
  - Prototype: `packages/ppx/src/Css_file.re:279` (`transform_component_value`) and `:540` (`transform_declaration`).
  - Main: `Css_file.re:296` and `:560`.
- **Type:** comes from `Css_grammar.infer_interpolation_types` and `Property_to_types.resolve_module_name` (`Property_to_types.re:26`). A `--custom: $(s)` declaration is passed through as a `string` (`Css_file.re:570-575`).
- **NAME** = `hash(namespace \0 path \0 type_key)`, with `_<n>` added when the same path appears n > 1 times in one declaration (`Hash_class.ml:12-17`).
  - Main prefixes it with a readable name: `--c-dq4mhq` (main `Hash_class.ml:170-212`). The prototype uses `--dq4mhq`.
- **namespace (the seed):**
  - Main: the hash of the rendered atom rules of the block that interpolate, joined (the "bundle", main `Css_file.re:1164-1194`).
  - Prototype: the hash of each interpolating declaration with its enclosing selector and at-rule rendered in front, joined (`Css_file.re:855` `interpolated_declarations`, `:913`).
  - Neither includes the module, the binding or the label. Identical interpolated text gives the same variable anywhere, in both versions.
- **`@property --NAME{syntax:"*";inherits:false;}`** is registered when every rule that reads the variable targets `&` itself.
  - Prototype: `Css_file.re:202` `atom_is_ampersand_local`, `:943`, `:1006`. Main: `:232`, `:1233-1248`, `:1321`.
- **Inline style:** `CSS.make` folds the pairs into the inline style with `ReactDOM.Style.unsafeAddProp`, and `CSS.merge` uses `ReactDOM.Style.combine` (`packages/runtime/native/CSS.ml:13-24`, `packages/runtime/melange/CSS.ml:13-24`; runtime unchanged).
  - Native (server-reason-react `ReactDOMStyle.ml:734-758`): `combine` appends the lists; both pairs stay in the `style` attribute (`--v:#FF0000;--v:#0000FF`), and the later declaration wins in the browser.
  - Melange (reason-react `ReactDOM.re:430`): `combine` is `Object.assign({}, a, b)`, so the later key overwrites the earlier one.
  - So on both targets, the later operand of `CSS.merge` wins for a shared variable name.

## 1–2. Inventory, and what the prototype emits

"Same" means the same rule shape and inline pairs as main, apart from the class name (`css-<hash(module, scope, binding, content)>`, no label) and the dropped variable prefix. The prototype output comes from `/tmp/claude-2020/-home-me-workplace-davesnx-styled-ppx/f3195aa1-9d5c-4800-8cb2-f0c9d9c665d4/scratchpad/probe/forms.re`, run through both ppxes.

| # | Form | Code (proto / main) | Test | Prototype output | Against main |
|---|---|---|---|---|---|
| 1 | Whole value `color: $(c)` | `Css_file.re:279,540` / `:296,560` | `snapshot/reason/reason-static-interpolation.t/input.re:11` | `.css-kau4s1{color:var(--dq4mhq);}`, `CSS.make("css-kau4s1", [("--dq4mhq", Color.toString(c))])` | same; variable hash identical to main (`--c-dq4mhq`) |
| 2 | Partial value `border: 1px solid $(c)`, `margin: $(a) $(b)` | same | `snapshot/reason/reason-cx-box-shadow-border.t/input.re:102`, `native/interpolation.t/input.re:53` | `.css-17sdlxt{border:1px solid var(--qk78j3);}` | same |
| 3 | Inside a function `calc(100vh + $(len))` | `Css_file.re:342` (`Function` recursion) | `css-support/admin-support-regressions.t/input.re:43` | `height:calc(100vh + var(--au2iih))` | same |
| 4 | Font-family list `Inter, $(fonts)` | same | `css-support/fonts-module.t/input.re:18` | `font-family:Inter, var(--u38lu9)`, `FontFamily.toString` | same |
| 5 | Module path `$(Theme.color)`, any expression `$(switch …)` | `Css_to_runtime.re:55` (re-parsed at `var.loc`) | `reason-static-interpolation.t/input.re:13`, `css-support/reason-switch-expr.t/input.re:10` | `--1qo7rnh` from `Color.toString(Theme.color)` | same |
| 6 | Shorthand with interpolation `box-shadow: 0 0 $(len) $(c)` | type inference by position | `reason-cx-box-shadow-border.t/input.re:107` | `box-shadow:0 0 var(--suk70r) var(--v0wx4v)`; **both** versions type `$(c)` as `Length` here, so a color is a type error (main's documented shorthand limit) | same |
| 7 | Same path twice in one declaration `margin: $(len) $(len)` | `Hash_class.ml:15` / main `:220` | `css-support/filter-effects-module.t/input.re:28-30`, `run.t:50` | `--95iaoz_1`, `--95iaoz_2`, one pair each | same |
| 8 | Same path in two declarations of one block | namespace | `interpolation-cases.t` (`b3`) | one variable `--11qjox2` for `color` and `background-color` | same |
| 9 | `!important` | value rendering | `css-support/monorepo-patterns.t/input.re:102` | `color:var(--1euhw1g) !important` | same |
| 10 | Inside a nested selector `&:hover { background-color: $(c) }` | `Css_file.re:855` | `css-support/nested-interpolation-var.t/input.re:17` | `.css-1n3nurt{color:var(--9jvjsp);}.css-1n3nurt:hover{background-color:var(--9jvjsp);}` | same rules; **variable hash differs** (main `--c-j6w04b`), because the seed has the `&:hover{}` context |
| 11 | Inside `@media … { color: $(c) }` | `Css_file.re:635` (body walk) | `snapshot/reason/reason-styled-global2-at-rule-interpolation.t/input.re:19` | `@media (min-width: 600px) {.css-1w7xzpi{color:var(--v1w80j);}}`, `inherits:false` | same; variable hash differs (main `--c-181posz`) |
| 12 | Under `& > *` / `& .child` (read by a descendant) | locality `Css_file.re:202` | `interpolation-cases.t` (`direct`, `desc`) | `.css-11h9ca8 > *{color:var(--104o4ck);}`, no `@property` (inherits) | same; variable hash differs |
| 13 | Under a sibling combinator `& + .x`, `:not(&)`, `:has(&)` | error `Css_file.re:781` / main `:917-927` | `css-support/sibling-interpolation-error.t`, `snapshot/reason/reason-cx-pseudo-payload-escape.t` | compile error | same (error text unchanged) |
| 14 | Custom property `--gap: $(s)` (string, unchecked) | `Css_file.re:570-575`, `Css_to_runtime.re:66` | `snapshot/reason/reason-cx-custom-property-interpolation.t/input.re:15` | `.css-lw5646{--gap:var(--1c4liro);padding:var(--gap);}` | same |
| 15 | `animation-name: $(kf)` | `Css_to_runtime.re:78` (`AnimationName.toStyleVars`) | `snapshot/reason/reason-keyframes-interpolation.t/input.re:13` | `animation-name:var(--xne7p7)` | same |
| 16 | `url($(x))` | error `Css_file.re:314` | `snapshot/reason/reason-styled-global2-font-face-interpolation.t/input.re:15` | compile error | same |
| 17 | At-rule prelude `@media (min-width: $(bp))` | error `Css_file.re:654` / main `:674` | `snapshot/reason/reason-cx-at-rule-interpolation.t/input.re:2`, new `interpolation-errors.t` | compile error | same |
| 18 | Selector `&.$(b)`, `& .$(b)`, `:not(.$(b))`, bare `$(b)` | `Css_file.re:425,458,489` / main `:442-503` | `css-support/selector-class-interpolation.t`, `selector-class-interpolation-empty.t/input.re:56`, `snapshot/reason/reason-styled-global2-selector-interp-bare-name.t/input.re:4` | the one class of `b` (`.css-f5hw46.css-592hej`) | main: the chain of all of b's atoms; same match, lower specificity (proposal 08) |
| 19 | Cross-module selector `.$(M.b)` | sentinel `Local_selector_environment.re:227`, `generate.ml` index | `css-support/empty-marker-identity.t/n.re:6` | sentinel resolved to one class | same mechanism |
| 20 | Selector reference to a binding with an interpolation | registry | `interpolation-cases.t` (`host`/`tone`), `interpolation-errors.t` (`refs.re`) | `.css-f5jem4.css-hhital{outline-color:var(--13wpxxh)}` | same |
| 21 | Selector reference to a binding with **two blocks** | `Css_file.re:267` `single_class`, `ppx.re:211-224`, `generate.ml:363-377` | `interpolation-errors.t` | **error** (new) | main: silently the last arm |
| 22 | String binding in a selector `& $(tag)` | registry `register_string_binding` | `interpolation-errors.t` (`refs.re`) | `.css-1nfyawc .span{…}` (always a class) | same |
| 23 | Pseudo-class argument `:nth-child($(n))` | lexer | `interpolation-errors.t` (`nth.re`) | `[%ocaml.error "Parse error while reading token '$(n)'"]` | same |
| 24 | Function body `x => [%css "padding: $(x)"]` | `ppx.re:230` | `interpolation-cases.t` (`f`) | one class; values per call | same |
| 25 | Branch arms `big ? [%css …] : [%css …]` | one block per arm | `interpolation-errors.t` | one class per arm (`css-1hyl4vh`, `css-ddju68`) | main: atoms per arm; same values |
| 26 | Inline `styles=[%css "color: $(c)"]` | `Styles_attribute` + `ppx.re:230` | `snapshot/reason/reason-styles-jsx-lowering.t` | one class (`css-eqkyf1`) | same |
| 27 | Static styled component `[%styled.div {\| color: $(c) \|}]` | `ppx.re:510` | `snapshot/reason/reason-static-interpolation.t/input.re:9` | `.css-1xaqss0{color:var(--dq4mhq);}`; no label | main `css-…-Static` |
| 28 | Dynamic styled component `(~c, ~w) => "color: $(c); width: $(w); &:hover{…}"` | `generate.re:1104` | `snapshot/reason/reason-dynamic.t`, `interpolation-cases.t` (`js/styled.re`) | `.css-1n4v2wu{color:var(--qvrcvr);width:var(--1hha8nh);}.css-1n4v2wu:hover{border-color:var(--qvrcvr);}` | same values, one class |
| 29 | Dynamic styled component with a `switch` between declaration sets | error `generate.re:1179` | `snapshot/locations/reason-dynamic-sequence.t`, `interpolation-errors.t` | "require a CSS string body" | same |
| 30 | `[%styled.global]` with `$(c)` | `Css_file.re:1089`, `Css_global_to_string.re:33` | `snapshot/reason/reason-styled-global2-interpolation.t` | `body{color:var(--1yvqgn3);}` plus runtime `:root{--1yvqgn3:…}` | same (namespace has the module; not a block) |
| 31 | `[%keyframe]` with `$(len)` | `Css_file.re:1021` | `snapshot/reason/reason-keyframes-interpolation.t` | `@keyframes keyframe-1mflmk3{0%{width:var(--fmkm90)}…}` | same variable; the keyframe name hash changes because the variable name lost its prefix |
| 32 | `[%cx]` | not expanded on main | `snapshot/reason/reason-classname-cx.t` | unchanged | same |
| 33 | `Selector` / `MediaQuery` variable types | `Css_file.re:2-3`, `Css_to_runtime.re:64` | none | never produced | dead code in both |

## 3–4. The cases asked for

Evidence:
- **Computed values:** headless Chromium on both main's and the prototype's output for the same sources. Sources: `/tmp/claude-2020/-home-me-workplace-davesnx-styled-ppx/f3195aa1-9d5c-4800-8cb2-f0c9d9c665d4/scratchpad/rt/src/{cases,other,main}.re`. Scripts: `rt/build.sh`, which compiled both in a temporary `packages/zprotort/` folder of this worktree and deleted it afterwards, and `rt/render.sh`.
- **Cram test:** `packages/ppx/test/css-support/interpolation-cases.t` pins the prototype's markup, sheets and JS.

| Case | Input | Main | Prototype | Result |
|---|---|---|---|---|
| a1 merge, identical text in two bindings | `a1 = c => "color: $(c)"`, `b1 = c => "color: $(c)"`; `merge(a1(red), b1(blue))` and the reverse | one variable `--c-dq4mhq`, two classes; the later operand wins (blue / red) | one variable `--dq4mhq`; blue / red | works as main |
| a2 merge, different paths | `a2 = x => "color: $(x)"`, `b2 = y => "color: $(y)"` | two variables; **sheet order decides**: blue in both merge orders | blue in both orders | works as main |
| a3 merge, same path, but `b3` also interpolates `background-color` | `merge(a1(red), b3(blue))` and the reverse | the seeds differ, so the variables differ; sheet order decides: blue both ways | blue both ways | works as main |
| b same block on parent and child | `own = c => "border-color: $(c)"`, parent red, child blue | parent red, child blue (`inherits:false`, each sets its own) | same | works as main |
| c `& > *` | `direct(red)` outer, `direct(blue)` inner, leaf under inner | mid span red, leaf blue (nearest inline value) | same | works as main; variable hash differs |
| c `& .child` | `desc(red)` outer with a `.child`, nested `desc(blue)` with a `.child` | outer child red, inner child blue | same | works as main; variable hash differs |
| d function merged with itself | `merge(f(red), f(blue))` and the reverse | class repeated (`css-…-f css-…-f`), the later value wins | same | works as main |
| e same text in two modules | `Cases.a1` / `Other.a1` merged; `Cases.desc(red)` around `Other.desc(blue)` around `.child` | one shared class **and** variable (main's class has no module, so the two rules dedup); merge: the later wins; leaf blue, mid red | two classes (module in the hash), one shared variable; the same results | works as main; see question Q1 |
| f1 reference to an interpolating binding | `host = "&.$(tone) { outline-color: $(red) }"`, `merge(host, tone(blue))` | outline red, color blue | same | works as main |
| f2 reference to a binding with two blocks | `pick = big => big ? [%css "width: 1px"] : [%css "width: 2px"]`; `& .$(pick)` | silently uses the last arm (`.css-…-user .css-1x769y4-pick`) | **error**, in the ppx (local) and in `generate` (cross-module) | was broken on main; **fixed** |
| g at-rule prelude | `@media (min-width: $(bp))` | compile error | same error | works as main |
| g selector position that is not a class reference | `& $(tag)` with `tag = "span"`; `:nth-child($(n))` | `.span` (class, not a type selector); parse error | same | works as main (both are main's rules) |
| h prop-dependent declaration set | `(~big) => switch (big) { … }` in `[%styled.div]` | error "require a CSS string body" | same | works as main (values from props work: case 28) |
| i native against Melange | everything above | n/a | `diff native.css js.css` is empty; the Melange JS has the same class strings and variable keys as the native markup | equal |

### Case a in detail (the one most likely to change)

- **When the variable is shared** (a1, d, e): both versions put both pairs in the inline style.
  - Native writes `style="--v:#FF0000;--v:#0000FF"`; Melange's `Object.assign` keeps the last one.
  - So `CSS.merge(x, y)` gives y's value. Main and the prototype share the variable under the same condition: identical interpolated text, including the path.
- **When the variables differ** (a2, a3): the result depends only on which rule is later in the sheet.
  - On main that is the position of the first occurrence of each atom; in the prototype it is the position of each block.
  - In these cases the order is the same (definition order in one file), so the results are equal.
  - Across files the order now follows block position instead of shared-atom position. This is outside interpolation; see `PROTO_REPORT.md` and `PROTO_LIBRARY_ORDER_REPORT.md`.

### Fix applied (f2)

- **`packages/ppx/src/ppx.re:211-224`:**
  - `record_css_binding` collects the distinct block classes of one top-level binding in `binding_blocks`, and registers them all, instead of replacing.
  - The entry is reset when a new top-level `let` of the same name starts (`ppx.re:768`, so shadowing still replaces) and per file.
- **`packages/ppx/src/Css_file.re:267`:**
  - `single_class` raises "`$(pick)` names a binding with 2 [%css] blocks…" for `.$(b)` and bare `$(b)` when the binding has more than one class.
  - It replaces main's "Bare `$(b)` … expanded to N class names" message, which only applied to atoms.
- **`packages/generate/generate.ml:363-377`:** a cross-module reference whose index entry has more than one class fails with the binding and its classes named.
- **Size:** +29 lines in the ppx, +14 in `generate`.
- **One existing test changed:** `packages/generate/test/sentinel-multi-class.t` pinned the atom chain (`"atom1 atom2 atom3"` becomes `.atom1.atom2.atom3`). I rewrote its description and promoted the new error output.

## Questions (design, not applied)

- **Q1. Should identical interpolated text in two blocks share one variable?**
  - Today, and on main, `--NAME` does not depend on the module or binding, so `Cases.desc` and `Other.desc` share `--6iazjw`.
  - Sharing keeps the merge rule "the later operand wins" (cases a1, d, e).
  - The cost: when two such blocks are on nested elements, both rules read the nearest value. Here that gives the same result as main.
  - Making names per block (proposal 07 option B) would change a1/e merges to sheet order.
  - Recommendation: keep sharing; it matches main.
- **Q2. Should the seed keep the selector context?**
  - It changes the variable hash for interpolations inside nested selectors and at-rules (forms 10–12) compared with main; the behaviour is the same.
  - Without the context, `common = "background-color: $(c)"` and `clickable = "&:hover { background-color: $(c) }"` would share one variable, and `merge(common(red), clickable(blue))` would turn the base background blue (found in step 1, test `minify-custom-property-collision.t`).
  - Recommendation: keep it.
- **Q3. Should a selector reference to a multi-block binding error, or name every arm?**
  - I applied the error, as proposal 08 C recommends.
  - The alternative is an extra shared class per binding (proposal 08 E).
- **Q4. Error text.** The cross-module error comes from `generate`, after the ppx stage, and names the input file and longident, not the source line of the reference. `[@@@css.refs]` has the location if the message should point there.

## Commands and results

Every command ran with `OPAMSWITCH=/home/me/workplace/davesnx/styled-ppx PATH=/home/me/workplace/davesnx/styled-ppx/_opam/bin:$PATH`, in the worktree.

| Command | Result |
|---|---|
| `dune build --root . @packages/ppx/test/css-support/interpolation-cases --auto-promote`, then without promotion | exit 0 |
| `dune build --root . @packages/ppx/test/css-support/interpolation-errors --auto-promote` | promoted |
| `dune build --root . @packages/generate/test/sentinel-multi-class --auto-promote` | promoted |
| `dune build --root . @fmt --auto-promote` | changed `ppx.re` layout only; then `@fmt` exit 0 |
| **`dune build --root .`** | **exit 0** |
| **`dune test --root .`** | **exit 0** (after the promotions; the first run failed only on `sentinel-multi-class.t`, explained above) |

## Not verified

- **OCaml 4.14:** not compiled (no 4.14 switch). The new code uses `Hashtbl`, `Option.iter`, `Option.value` and `List.filter` only.
- **Computed styles from Melange:** the Melange output is compared by class strings, variable keys and sheet (`diff` empty), not rendered in a browser. Native markup was rendered in Chromium; the Melange `Object.assign` semantics come from reading `reason-react/melange/ReactDOM.re:430`.
- **Dynamic styled components on native:** not compiled. They emit `[@deriving abstract]`, which server-reason-react's ppx rejects in my scratch build; the existing tests only snapshot them.
- **Interactive states:** hover, focus and media-query states were not exercised in the browser; only default-state values.
- **Real code:** the monorepo was not checked for bindings that a selector references while they hold several blocks (the new error). Proposal 08 counted 0 bare `$(b)` uses but did not count multi-arm targets of `.$(b)`.

## Per-block variable names (2026-11-13)

**Change:** the variable seed is now the block class. Every `--NAME` is `hash(block class \0 path \0 type_key)`.

- The block class is `css-<murmur2(module \0 scope \0 binding \0 content)>`, and the content is the whole printed block. So the selector and at-rule context stays in the seed (Q2 unchanged), and the module, scope and binding are added.
- One block used several times (a function called twice) keeps one class, so it keeps its variables.
- Two different blocks never share a variable.

### 1. Lines changed, and what could be removed

**The hunks that implement it** (for a revert, restore exactly these):

1. `packages/ppx/src/Css_file.re`, in `Css_transform.transform_rule_list`: `let var_namespace = class_name;` replaces the 7-line `Hash_class.namespace_of_content(String.concat("", List.concat_map(rule => interpolated_declarations(rule), rules)))`.
2. `packages/ppx/src/Css_file.re`: the 30-line `let rec interpolated_declarations = (~context="", rule) => …` is deleted; it was only used by that seed.
3. `packages/ppx/src/Hash_class.ml`: `let namespace_of_content content = …` is deleted (no other user).

**Net:** +1 −38 lines. Copies of the before-state files: `/tmp/claude-2020/-home-me-workplace-davesnx-styled-ppx/f3195aa1-9d5c-4800-8cb2-f0c9d9c665d4/scratchpad/Css_file.before-perblock.re` and `Hash_class.before-perblock.ml`.

**Not removed:**
- `transform_rule_list` still takes `~class_name` for `Transform.run`.
- Keyframes and `[%styled.global]` keep `Hash_class.scoped_namespace` (they are not blocks).

**Test text changed with it** (prose only, outputs promoted):
- `css-support/atomic-var-collision-labels.t`, `css-support/atomic-var-collision-cross-module.t`, `css-support/keyframe-var-collision-cross-module.t` and `snapshot/reason/reason-cx-custom-property-collision.t`. Their text said identical declarations share one variable; it now says each block has its own.
- `css-support/interpolation-cases.t`: the merge sentence.
- Stale atom-era comments remain in `snapshot/reason/reason-cx-bundle-interpolation.t/input.re` (input comments; they do not reach the output).

**Promoted outputs:**
- 45 test files, with the full diff before promotion in `PROTO_PERBLOCK_TEST_DIFF.txt`.
- With variable names normalized, every changed line is one of three things:
  1. a variable rename;
  2. extra `@property` lines where two blocks used to share a variable (6 files: `atomic-var-collision-labels`, `atomic-var-collision-cross-module`, `reason-cx-bundle-interpolation`, `reason-cx-full-integration` ×2, `interpolation-cases` ×4);
  3. refmt rewrapping a `CSS.make(…)` call, or a `[@@@css.classes]` rule index shifted by one after an added `@property` line.
- No class name and no rule body changed apart from variable names. Checked by script over the diff (normalize `--NAME`, compare the `-` and `+` multisets).

### 2. Cases a–i

Chromium, default state, the same sources and scripts as above (`rt/build.sh`, `rt/render.sh`, `rt/render3.txt`). Colors: R = rgb(255,0,0), B = rgb(0,0,255).

| Element | Input | Main | Proto before (shared variables) | Proto after (per block) |
|---|---|---|---|---|
| a1_rb | `merge(a1(red), b1(blue))`, identical text, two bindings | B | B | B |
| a1_br | `merge(b1(blue), a1(red))` | **R** (later operand) | **R** | **B** (sheet: `b1` after `a1`) |
| a2_rb / a2_br | different paths `$(x)` / `$(y)` | B / B | B / B | B / B |
| a3_rb / a3_br | `a1` with `b3` (extra interpolated declaration) | B / B (bg B) | B / B | B / B |
| d_rb | `merge(f(red), f(blue))` | B | B | B |
| d_br | `merge(f(blue), f(red))` | R | R | R (one block, one variable: the later operand) |
| e_rb | `merge(Cases.a1(red), Other.a1(blue))` | B | B | B |
| e_br | `merge(Other.a1(blue), Cases.a1(red))` | **R** | **R** | **B** (sheet: `Other` after `Cases`) |
| e_leaf | `Cases.desc(red)` > `Other.desc(blue)` > `.child` | B | B | B |
| e_mid | `Cases.desc(red)` > `.child` | R | R | R |

**What changed:**
- **a1_br and e_br** now follow the sheet order instead of the merge order, as asked: "the sheet order decides, and two different blocks never share a variable."
- **e_leaf** keeps its value for a different reason. Both `.Cases .child` (now reading red) and `.Other .child` (reading blue) match, and `Other` is later in the sheet. With `Other` first in the sheet it would be red; before, it was blue whatever the order.

**Unchanged:**
- b (each element sets its own value) and c (`& > *` / `& .child`, one block on nested elements, so the nearest value wins).
- d (one block used twice, the later operand wins) and f1.
- g and h (errors), and i.

**Of the 25 measured values,** 23 are equal to main and 2 differ (a1_br, e_br).

### 3. Copies in two libraries

New test `packages/ppx/test/css-support/per-block-variable-copies.t`:
- One `shared/Button.re` is copied (`copy_files`) into a native library `ahkit_native` and a Melange library `ahkit`, both `wrapped false`, like `ahkit/native` and `ahkit/src`.
- Same module name, scope, binding and content give the same class (`css-n6ywpk`) and the same variable (`--mwjh6k`).
- `diff native.css src.css` is empty.
- `generate` over both copies exits 0 (collision check passes) and writes each block once.

### 4. Size

`node size/measure.mjs` (Node zlib: gzip level 9, brotli quality 11). The "before" binary was rebuilt from the saved files (`size/ab.sh`), and the source was restored afterwards (`cmp` checked).

| Sheet | Before raw / gzip / br | After raw / gzip / br | Distinct variables |
|---|---|---|---|
| `css-support/all-interpolations.t` (largest test input, 1,627 lines, dev) | 42,135 / 11,076 / 9,965 | 42,123 / 11,071 / 9,963 | 128 / 128 |
| same, `--env production` | 41,226 / 11,040 / 9,936 | 41,214 / 11,033 / 9,939 | 128 / 128 |
| `css-support/monorepo-patterns.t` | 4,113 / 1,104 / 968 | 4,101 / 1,104 / 965 | 28 / 28 |
| `css-support/monorepo-cx-patterns.t` | 1,383 / 483 / 397 | 1,379 / 481 / 401 | 10 / 10 |
| interpolation cases (`cases.re` + `other.re`, built for this purpose) | 882 / 325 / 279 | 1,069 / 368 / 324 | 8 / 13 |

- In the repository's test inputs, no interpolated text repeats across blocks, so per-block naming costs nothing there (±4 bytes from different hash lengths).
- The cost appears only where identical interpolated text repeats in several blocks: one `@property` line plus one longer name per extra variable. That is +45 bytes brotli for 5 split variables in the cases sheet.
- The demo has no repeated interpolations.
- A monorepo number is to be measured separately (proposal 07 found 388 namespaces shared by 2+ labels there, which is the population that grows).

### 5. Native against Melange

`interpolation-cases.t` still passes with `diff native.css js.css` empty. The Melange JS keys (for example `"--ytca7e"` for `a1`) equal the native inline style keys. `per-block-variable-copies.t` shows the same across two libraries.

### Commands

Every command ran with `OPAMSWITCH=/home/me/workplace/davesnx/styled-ppx PATH=/home/me/workplace/davesnx/styled-ppx/_opam/bin:$PATH`, in the worktree.

| Command | Result |
|---|---|
| `dune test --root .` before promotion | exit 1, 45 files, saved to `PROTO_PERBLOCK_TEST_DIFF.txt` |
| `dune test --root . --auto-promote`, then `@fmt --auto-promote` | no format change |
| **`dune build --root .`** | **exit 0** |
| **`dune test --root .`** | **exit 0** |
| **`dune build --root . @fmt`** | **exit 0** |

These ran after the size script restored the source.

### Not verified

- OCaml 4.14 (no switch here).
- Monorepo sheet size.
- Melange rendered in a browser (compared by keys and sheet only).
- Hover and media states.

## Selector references to function bindings (2026-11-13)

**Ruling:** in `.$(b)` / `&.$(b)`, `b` must be a class name value (a `[%css]` value binding or a string), never a function.

### 1. How a selector reference resolves today

The same on main and in the prototype:

**Local reference (`$(b)`, `$(M.b)` where `M` is a module of this file):**
- `Css_file.re` `transform_subclass_selector_to_list` / `transform_simple_selector` (prototype `:458`, `:425`; main `:485`, `:442`) call `Local_selector_environment.resolve_selector_class_ref` (`Local_selector_environment.re:227`).
- That function looks the name up in a per-file table filled by `register` (`ppx.re` `record_css_binding` for `[%css]` bindings and styled modules; `register_string_binding` for `let b = "…"`, prototype `ppx.re:618`).
- The ppx writes the class string straight into the `[@css]` rule. **The emitted code contains no use of `b`, so the compiler never sees `b` at that place.** The ppx knows only the name and the classes it recorded.

**Cross-module reference (`$(M.b)`, `M` not in this file):**
- The ppx writes a sentinel `\000M.b\000` into the rule and a `[@css.refs]` entry. `generate` replaces the sentinel from the `[@@@css.bindings]` index.
- The ppx also emits a synthetic `let _ = M.b` at the top of the file (`make_synthetic_dep`, prototype `ppx.re:147`, main `:147`) for dependency tracking.
- So the compiler sees `M.b`, but untyped: any type is accepted, including a function.

**Not a binding at all:**
- A name that is not in the table and has no dot is an error, "does not refer to a [%css] binding or string literal" (`Local_selector_environment.re` error branch).
- A dotted name that is not a local module is treated as cross-module, so a record field `r.cls` becomes a sentinel plus `let _ = r.cls`.

### 2. Behaviour, before and after (test `packages/ppx/test/css-support/selector-ref-function.t`, full output)

| Case | Input | Main | Prototype before | Prototype after |
|---|---|---|---|---|
| (a) function, one block | `let tone = c => [%css "color: $(c)"]`, `&.$(tone)` | resolves to `tone`'s class, silently | same | **error at the reference**: "Selector interpolation `$(tone)` refers to a function…" |
| (b) function, two blocks | `let pick = big => big ? [%css …] : [%css …]`, `& .$(pick)` | silently the last arm | two-block error | **function error** |
| (c) value, two blocks | `let pick = cond ? [%css …] : [%css …]` | silently the last arm | two-block error | **two-block error** (still reachable, kept) |
| (d) string | `let b = "foo"`, `&.$(b)` | `.foo` | `.foo` | `.foo` |
| (e) int | `let n = 3`, `&.$(n)` | "does not refer to a [%css] binding" | same | same |
| (e) record field | `&.$(r.cls)` | treated as cross-module: sentinel + `let _ = r.cls` (fails to compile: `r` is defined later) | same | sentinel + `let _: CSS.styles = r.cls` (still a compile error) |
| (e) value of a local module | `module M = { let v = 1 }`, `&.$(M.v)` | "does not refer to a [%css] binding" | same | same |
| (f) cross-module (a) | `.$(Target.tone)` | compiles; resolves to the class | same | **compile error, native and Melange:** "The value Target.tone has type Css_types.Color.t -> CSS.styles but an expression was expected of type CSS.styles", at the reference |
| (f) cross-module (b) | `.$(Target.pick)` | compiles; last arm | compiles; `generate` two-block error | **compile error**: "bool -> CSS.styles … expected CSS.styles" |
| (f) cross-module value | `.$(Target.marker)` with `let marker = [%css ""]` | compiles | compiles | compiles |

### 3. The change: two mechanisms, one for each kind of reference

**Local references: syntactic check in the ppx.**
- `ppx.re` `is_function`: true when the bound expression is `Pexp_function`, through `Pexp_constraint`, `Pexp_coerce` and `Pexp_newtype`.
- `map_ordered_structure`'s `Pstr_value` branch calls `Local_selector_environment.mark_function(~file, ~scope, ~name, is_function(binding.pvb_expr))` for each top-level binding. A later non-function `let` of the same name unmarks it, so shadowing works.
- `Local_selector_environment.re`: a `functions` table and `mark_function`. `lookup_local_class_ref` now returns the resolved path, and `resolve_selector_class_ref` raises the error with the location of the reference. `clear` empties the table. `Local_selector_environment.rei` exports `mark_function`.
- A typed use does not work here: the synthetic items are placed at the top of the file, before `b` is defined. Placing a use at the reference would need a different emission point, and local string bindings would need another type (`string`).

**Cross-module references: typed use.**
- `make_synthetic_dep` now emits `let _: CSS.styles = M.b` when the last segment of the path is a value name.
- A capitalized last segment (a styled component module such as `Box.Box`) keeps the untyped `let _ = …`.
- `CSS.styles` exists in both runtimes (`type styles = string * ReactDOM.Style.t`, `packages/runtime/native/CSS.ml:7`, `packages/runtime/melange/CSS.ml:7`). The test compiles a native and a Melange copy and shows the same error on both.
- Cross-module targets are always `[%css]` bindings (`Css_bindings` records only those; strings are local only), so `CSS.styles` is the right type. The ppx cannot know syntactically that `M.b` is a function: it sees only the longident.

**Why two mechanisms:**
- The syntactic one cannot see across modules.
- The typed one cannot see local bindings: they are defined after the synthetic items, and a local string binding has type `string`.
- Each one is the smaller fix for its own case.

**Size:** about +60 lines in `ppx.re`, `Local_selector_environment.re` and `.rei`: `is_function` 9, `mark_function` call 6, typed pattern 20, table, `mark_function`, path return and error 20, interface 3.

**A runtime check** (two lines):
- The sheet is static, and the reference is resolved before run time into a selector class, so the runtime never sees `b`; there is nothing to check unless the ppx also emits code at every reference site.
- It could only report, not repair: it would need a run-time class registry plus a check per reference in every bundle, after the sheet already holds the wrong selector. The compile-time errors above are cheaper and earlier.

### 4. The two-block error

It is still reachable for a non-function value, case (c) (`let pick = cond ? [%css …] : [%css …]`), so I kept it. For functions it is now shadowed by the function error. The cross-module two-block check in `generate` stays too: it catches a value with two blocks referenced from another module.

### 5. Monorepo exposure (read-only, no build)

**Method:** `/tmp/claude-2020/-home-me-workplace-davesnx-styled-ppx/f3195aa1-9d5c-4800-8cb2-f0c9d9c665d4/scratchpad/selref/scan.ts` over `/home/me/workplace/monorepo/frontend` (`.re`, `.ml`, `.mlx`; comments removed; `node_modules`, `_build` and dot folders skipped).
- It finds every `.$(name)` in files that contain `[%css`, `[%cx` or `[%styled`.
- For a bare name, it finds `let name` in the same file; for `M.name`, in the files whose module name is `M`.
- It classifies the definition by regex: Reason `= (…) =>` / `= x =>` / `= fun` is a function; OCaml/mlx `let name args =` or `= fun|function` is a function; `= [%css` is a value; `= "` is a string.

**Result:** 8,339 files, 235 files with references, 892 references.

| Classification | References |
|---|---|
| Local value | 805 |
| Local string | 8 |
| Cross-module value | 51 |
| Function (script) | 0 |
| Unclassified (local "other" 24, cross-module unresolved 4) | 28 |

I checked the 28 by hand. The local ones resolve to value bindings defined at the top of the file; the script had matched later inner `let`s with the same name, for example `AgentDeskInboxPage.mlx:13`, `Table.mlx:185`, `LinkMenu.mlx:17`, `QuickSwitcher.mlx:328`, `WpSafeContent_Css.ml:20`. The 4 cross-module ones are empty markers: `ScrollArea.Css.overflowing`, defined at `ChartTooltip.mlx:84`, and `Css.focusedProject` / `Css.activeProject` at `ProjectDropdown.mlx:12-13`.

**Estimate: 0 of 892 references target a function.** Regex limits: a function written as a partial application (`let b = make(x)`) or bound through a module alias would be missed. The build check will settle it.

### Test changes

- **New:** `selector-ref-function.t`, covering cases a–f, with full output.
- **`interpolation-cases.t`:** case f1 changed to the allowed form (`let tone = [%css "color: $(blue)"]`, a value that interpolates a module-level value; the render uses `CSS.merge(host, tone)`).
- **`interpolation-errors.t`:** `refs.re` changed the same way (`let blue = CSS.blue` added), and `local.re` (function `pick`) now shows the function error. I updated its prose.
- **Promoted, explained:** 7 cross-module tests (`selector-class-interpolation-cross-module{,-alias,-mixed,-empty-marker}.t`, `selector-class-interpolation-same-file-submodule-forward.t`, `selector-class-interpolation-self-submodule-cross-module.t`, `styled-global2-selector-interp-cross-module.t`) and `empty-marker-identity.t` only change `let _ = M.x` into `let _: CSS.styles = M.x`.
- The diff before promotion is in `PROTO_SELREF_TEST_DIFF.txt`.

### Commands

Every command ran with `OPAMSWITCH=/home/me/workplace/davesnx/styled-ppx PATH=/home/me/workplace/davesnx/styled-ppx/_opam/bin:$PATH`, in the worktree.

| Command | Result |
|---|---|
| `dune test --root .` before promotion | exit 1: 10 files; the 8 typed-`let` files above plus `interpolation-cases.t` and `interpolation-errors.t` (case f1, then fixed) |
| **`dune build --root .`** | **exit 0** |
| **`dune test --root .`** | **exit 0** |
| **`dune build --root . @fmt`** | **exit 0** |

### Not verified

- OCaml 4.14 (no switch). `Pexp_function`, `Pexp_coerce` and `Pexp_newtype` are ppxlib AST constructors, so they do not depend on the compiler version.
- `include` of a module with a function binding: `include_module` copies class entries but not the function marks, so a reference through an `include` is not caught locally.
- The monorepo build.

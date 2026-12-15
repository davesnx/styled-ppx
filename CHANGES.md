# Changes

## 0.62.0

- [FEATURE] Add PPX flag `--env development|production`. `development` enables `--dev` marker classes. `production` enables `--minify`, which minifies CSS (@davesnx)
- [FIX] Parse the Selectors Level 4 `An+B of S` form of `:nth-child()`/`:nth-last-child()` (`:nth-child(2n+1 of .x)`), and functional pseudo-elements such as `::part(foo)` and `::slotted(.bar)`. The lexer only special-cased `nth-*` names for An+B payloads and gave every other identifier followed by `(` a generic function token that `::`-parsing never handled, so both forms hit a raw parse error; the renderer already had support for the "of S" AST shape, just not a parser path to it (@davesnx)
- [FIX] Accept CSS Nesting's relative-selector shorthand in a nested rule's prelude: `.parent { > .child {} }`, `+ .sib {}` and `~ .sib {}` resolve exactly like `& > .child`. The root of `[%css]`, `[%styled.global]` and a raw stylesheet still rejects a leading combinator, and `[%styled.global]` now also rejects one inside an at-rule block with no enclosing style rule (`@media print { > .a {} }`), the same way it rejects a parentless `&`, instead of shipping unresolved `&` (@davesnx)
- [FIX] Report correct error locations for `[%css]`, `[%styled.*]`, `[%styled.global]` and `[%keyframe]` strings in `.ml` files. The ppx always skipped the opening quote or `{id|` to find the string's content, but OCaml's lexer (unlike Reason's) already starts the string's location at the content, so every location in a `.ml` file was shifted right by the delimiter's width: one column for `"..."`, two for `{|...|}`. For example, `[%css "@import 'x.css';"]` pointed past the `@` (@davesnx)
- [FIX] Stop a style rule's selector location from including the whitespace between the selector and what follows it (`{`, `,`, or end of prelude). `&:hover { color: red; }`'s error location for `&:hover` covered `&:hover ` with the trailing space, one character wider than the selector itself (@davesnx)
- [FEATURE] Register the css-fonts-5 metric-override descriptors `ascent-override`, `descent-override`, `line-gap-override` (each `normal | <percentage>`), and `size-adjust` (`<percentage>`), so a valid `@font-face` block declaring them compiles instead of failing with an unknown-descriptor error (#580) (@davesnx)
- [FIX] Reject the `@font-face`-only descriptors (`src`, `unicode-range`, `font-display`, `ascent-override`, `descent-override`, `line-gap-override`, `size-adjust`) in any declaration outside an `@font-face` block. `.title { ascent-override: 90%; }` previously compiled and emitted a descriptor browsers ignore; it now fails with `Descriptor 'ascent-override' is only valid inside @font-face`. The reverse holds too: an `@font-face` body accepts descriptors only, so `@font-face { color: red; }` fails with `Property 'color' is not a @font-face descriptor` (@davesnx)
- [FIX] Lex an escaped identifier into its canonical CSS spelling instead of the decoded text. The lexer decoded `\31 a` to `1a` and dropped the escape, so `.\31 a { color: red; }` (class `1a`) rendered as the invalid `.1a{...}`, and `.a\.b { color: red; }` (one class named `a.b`) rendered as `.a.b{...}` — two classes, changing what the selector matches with no error at all. Every identifier token (class, id, type selector, attribute, pseudo-class, custom property name, custom ident, dimension unit) now re-escapes per CSSOM `serialize an identifier` as it is lexed; a hash that does not start an identifier (`#123456`) is a color and keeps its decoded text (@davesnx)
- [FIX] Parse statement at-rules by what follows their prelude instead of a fixed name list, so `@layer a, b;` and any future statement at-rule work in `[%styled.global]`; the one-token `AT_RULE_STATEMENT` is gone. Trailing whitespace in a statement prelude is trimmed, so `@import "x.css" ;` renders as `@import "x.css";` (@davesnx)
- [FIX] Make `clamp()` and `env()` reachable from `<length>` and `<percentage>` values (`width: clamp(10px, 5vw, 100px)`, `padding-top: env(safe-area-inset-top)`), not just registered as standalone functions. `Extended_length`/`Extended_percentage` enumerated `calc()`/`min()`/`max()` but omitted their peers, rejecting every property built on them; extend `Extended_angle`, `Extended_time`, `Extended_time_no_interp`, and `Extended_frequency` with `clamp()` too for the same reason. Also fix `env()`'s own grammar, which required a literal `,` even with no fallback value, rejecting the common `env(name)` form used by every real safe-area-inset call (@davesnx)
- [FIX] Accept `var(--x,)` and `var(--x, )`, an explicitly empty fallback, which css-variables-1 defines as a valid, meaningful zero-length value distinct from omitting the fallback entirely (`var(--x)`). `var()`'s fallback grammar wrapped the comma and `<declaration-value>` in one optional group, and `<declaration-value>` itself requires at least one token, so an empty fallback made the whole group's atomic match fail and left the comma unconsumed, rejecting the value outright; a fallback with a comma inside it (`var(--x, a, b)`) was unaffected. The comma is now its own required token once a fallback is present, wrapping only `<declaration-value>` as independently optional, so an empty fallback renders back out with the comma preserved (@davesnx)
- [FIX] Lex a signed number whose sign is directly followed by a decimal point, with no leading digit (`-.5px`, `+.5s`), instead of crashing the whole PPX with an uncaught `Failure("float_of_string")`. `consume_number` only matched a sign together with at least one following digit, so it consumed nothing for this spelling and produced an empty number representation (@davesnx)
- [FIX] The parser drops leading and trailing whitespace from a declaration's value, so the renderer, the autoprefixer and the validator all see the same value. A declaration terminated by `}` or end of input with a source-level space before the terminator (`{ display: flex }`) now renders and hashes identically to the same declaration terminated by `;` (`{ display: flex; }`); previously the two rendered as `display:flex;` and `display:flex ;`, minting distinct classes for byte-identical CSS. The autoprefixer no longer skips the `-webkit-grab` / `fit-content` prefixes for such a value, and a css-wide keyword no longer bypasses the property-name check (`colr:inherit;` is now an error) (@davesnx)
- [BREAKING] Remove `--minify` from `styled-ppx.generate`. Move the setting to the PPX stanza, for example `(pps styled-ppx --env production ...)`. The PPX records the environment in each compiled file; the generator minifies only when every input declares production and warns when environments are mixed (@davesnx)
- [BREAKING] Statically extract CSS from `[%css]`, `[%styled.<tag>]`, `[%styled.global]`, and `[%keyframe]` (#573). Add a dune rule that runs `styled-ppx.generate` over post-PPX files and load the generated stylesheet. Runtime stylesheet insertion is removed (@davesnx)
- [BREAKING] Compile each `[%css]` block to one class, `css-<hash>`, with no label. The hash is seven base36 characters: four from the module name, shared by every class of the module, and three from the module name, the submodule path, the binding name, the block's rules with their selector references resolved, and the block's interpolated expressions, so an empty block (`let m = [%css {||}]`) has a class too. When a different block of the same module already holds the class, the later block widens its own hash to four, five or six characters; earlier blocks keep their names, and only a clash at six characters is a compile error. A `copy_files` twin of a module (same file name, same text) gets the same classes. Interpolations in `[%css]` use custom properties named like classes, `--<module prefix><hash>`, hashed from the module, the block's interpolated declarations with their selectors and at-rules, the path and the type: two blocks of one module with the same interpolated text share a variable, and blocks of different modules never do. `CSS.merge` concatenates classes: when two merged blocks set the same property, the block that comes later in the stylesheet wins, and the argument order of `CSS.merge` has no effect, except for a shared variable, where the later operand wins. A selector reference `.$(binding)` is now one class, where it was one class for each declaration of the binding, so a rule that uses one has a lower specificity and can lose to a rule it used to beat. To make a default lose to an override, put the default inside `:where()` (@davesnx)
- [FEATURE] Order the stylesheet by module dependencies: given the library's `.cmt` files next to its `.pp.ml` files (`styled-ppx.generate --output styles.css %{deps}` with `(glob_files .<lib>.objs/melange/*.cmt)`, or `byte/` for a native library), `styled-ppx.generate` writes a module's blocks after the blocks of every module it imports, source order inside a file. Each input takes the `.cmt`s with the longest source file that its path ends with; a `.cmt` that is the best match of two inputs, or whose source is not an input, is ignored. Modules with no import between them, and all modules when no `.cmt` is given, come in path order; a `.cmt` it cannot read gives a warning and the path order; a cycle is an error that names the modules (@davesnx)
- [FEATURE] Name every block and block variable of a module before any ppx expands it: a naming pass sees both the native and the client view of the module (`switch%platform`, `browser_only`, `[@platform]`), so a block that exists in one build only no longer widens a later block's class in that build alone. A `[%css]` written by another ppx during expansion is an error (@davesnx)
- [FEATURE] `styled-ppx.generate` writes one sheet per run, usually one per library. An app that loads several library sheets must load them in library dependency order, which dune's library graph gives (`dune describe workspace`). Modules with the same file name in two libraries can give two blocks one class; to catch it, run `styled-ppx.generate` once over the `.pp.ml` files of every library and ignore the stylesheet (@davesnx)
- [FEATURE] Name a sheet's dune libraries on its first line: `/* This file is generated by styled-ppx, do not edit manually; libraries: ui ui_native */`. The PPX records dune's `library-name` cookie as `("library", name)` in each file's `[@@@css.config]`, and `styled-ppx.generate` lists the distinct names of its inputs, sorted. Without the cookie (the PPX run outside dune, or an executable), the line has no library list (@davesnx)
- [BREAKING] Remove the ReScript runtime, `styled-ppx.rescript`, together with its tests, demo, and VSCode syntax (@davesnx)
- [BREAKING] Remove `styled-ppx.string-interpolation` and the obsolete pre-extraction runtime-lowering modules (@davesnx)
- [BREAKING] Make `styled-ppx.css-parser`, `styled-ppx.css-grammar-parser`, `styled-ppx.css-spec-parser`, `styled-ppx.css-extraction`, and `styled-ppx.murmur2` package-private. Supported libraries are `styled-ppx`, `styled-ppx.native`, and `styled-ppx.melange`; `styled-ppx.generate` remains the public generator CLI (@davesnx)
- [BREAKING] `[%styled.global]` now returns a `React.element`. Render that element instead of calling the removed `to_buffer` API (@davesnx)
- [BREAKING] Remove `cx2` (@davesnx)
- [BREAKING] [FIX] Replace `CSS.Types.TextEmphasisPosition.LeftRightAlignment` and `.OverOrUnder` with `CSS.Types.TextEmphasisPosition.t`. It accepts `` `over ``, `` `under ``, `` `overRight ``, `` `overLeft ``, `` `underRight ``, and `` `underLeft `` and provides the `toString` witness required by interpolated `text-emphasis-position`. The build now checks runtime witness paths against `styled-ppx.native` (@davesnx)
- [BREAKING] Reject interpolated declarations under selectors that target outside `&`'s subtree, such as `& + div { color: $(c) }`, because the inline custom property cannot reach the target. Use a literal value, a globally inherited custom property, or target `&` or one of its descendants (@davesnx)
- [FEATURE] Allow any OCaml or Reason expression inside `$(...)`, rather than only identifiers and module paths (#572) (@davesnx)
- [FEATURE] Add `CSS.empty`, `CSS.styles`, and `CSS.className` (@davesnx)
- [FEATURE] Support `font-family` interpolation with arrays of font families (@davesnx)
- [FEATURE] Validate `@media`, `@supports`, and `@container` preludes at compile time, including media-feature values and range syntax (@davesnx)
- [FEATURE] Validate descriptors for `@font-face`, `@font-palette-values`, `@view-transition`, and `@counter-style` (@davesnx)
- [FEATURE] Accept `min-` and `max-` forms of container range features: `width`, `height`, `inline-size`, `block-size`, and `aspect-ratio`. Discrete `orientation` has no prefixed forms (@davesnx)
- [FEATURE] Fail `styled-ppx.generate` when two blocks with different rules get the same class (for example two modules with the same name in one sheet). The error names both bindings (or says a block is anonymous) and gives both locations; change the content of one block, or bind one of them to a different name (@davesnx)
- [FEATURE] Reject a selector reference `.$(b)` to a function. A selector needs a class name: `b` must be a `[%css]` value binding or a string. In one module the ppx reports it; across modules the ppx emits a typed use `let _: CSS.styles = M.b`, so the compiler reports it (@davesnx)
- [FIX] Reject a selector reference `.$(b)` when `b` is a function or holds two or more `[%css]` blocks, such as `let b = flag ? [%css "..."] : [%css "..."]`, which has no single class; it used to resolve to one of the blocks with no message. A binding that holds exactly one block anywhere in its body resolves to that block's class, also when the block is merged with a class that is not a block (`[%css "..."] +++ other`) or sits inside `let ... in`. Aliases (`let b = a`) are not followed: reference the block itself. The ppx reports these in one module; across modules `[@@@css.bindings]` exports a function or a binding with several blocks with an empty class string and `styled-ppx.generate` reports it at the reference. Known limit: `let b = flag ? a : [%css "..."]` holds one block, so `.$(b)` resolves to the inline block only (@davesnx)
- [FIX] A binding can reference the binding of the same name it replaces (`let a = [%css "..."]; let a = [%css "& .$(a) { ... }"]`), as in OCaml. A reference to a binding of its own `let rec` group is an error that says so (@davesnx)
- [FIX] Give a block bound by an inner `let` the identity of its top-level binding, so `let t = (let s = [%css "..."] in ...)` no longer shares a class with a top-level `s` of the same text. `[@@@css.classes]` shows the path (`M.t.s`) (@davesnx)
- [FEATURE] Add `--log error|warning|info|debug` and `--debug` to `styled-ppx.generate`; diagnostics now use the `styled-ppx:` prefix (@davesnx)
- [PERF] Register interpolation variables read only by `&` with `@property { syntax: "*"; inherits: false }`, limiting style invalidation to that element. The targeted benchmark measured up to a 25x median style-recalculation improvement; unsupported browsers retain the previous inherited behavior (@davesnx)
- [FIX] Hash the UTF-8 bytes of a block instead of the low byte of each UTF-16 code unit, so different non-ASCII content no longer gets the same class: `content: "…"` and `content: "✦"` hashed the same, and so did `…`, `✦` and `&`. Class names, variable names and keyframe names of blocks whose content has a non-ASCII character change; ASCII-only blocks keep their names. The hash no longer equals `@emotion/hash` for non-ASCII input (@davesnx)
- [PERF] Hash class names in linear time. murmur2 read its input through a list by index, which was quadratic in the length of the hashed text (@davesnx)
- [PERF] Replace linear rule-deduplication scans with hash-based membership. This makes extraction about 43% faster for 1,600 declarations and about 12% faster on realistic heavy files (@davesnx)
- [FIX] Stop the opam package from installing repository-only executables: `standalone`, `rewriter`, `ppx-native-test-runner`, `as_standalone`, `ast-renderer`, `lexer-renderer`, `spec-renderer`, and `demo-exe` (@davesnx)
- [FIX] Resolve class interpolation in selectors such as `&.$(other)`, `:not(&.$(other))`, and `:has(.$(other))` to extracted classes instead of emitting literal `$(...)` text and phantom inline variables. References in the same compilation unit resolve in the PPX; cross-module references resolve in `styled-ppx.generate` when their files are included. Missing and cross-library references report located errors (@davesnx)
- [FIX] Fix compiler crashes when parsing legacy `-webkit-gradient(...)` and `-webkit-mask-box-image` values whose internal registry references omitted the leading dash. A registry-closure check now validates grammar lookups with the same key derivation as generated parsers (@davesnx)
- [FIX] Parse `:nth-*()` An+B syntax correctly, including uppercase forms, `n-3`, and `2n- 3`. Invalid units, fractional or oversized coefficients, and malformed payloads now produce located errors instead of truncation or `Failure("int_of_string")` crashes (@davesnx)
- [FIX] Report invalid UTF-8 in CSS payloads at the offending byte instead of crashing with `Sedlexing.MalFormed` (@davesnx)
- [FIX] Hoist statement at-rules such as `@import`, `@namespace`, and statement-form `@layer` before style rules while preserving their relative order (@davesnx)
- [FIX] Point interpolation, bare-pseudo, and `@media` prelude errors at the offending source token, with compiler excerpts and carets (@davesnx)
- [FIX] Generate `makeProps` and a public `make` wrapper for native components, fixing `Unbound value X.makeProps` with the new server-reason-react JSX transform (@davesnx)
- [FIX] Pin server-reason-react to 82c52e8a so `styles=` on an element that already has an optional `?className` or `?style` type-checks and merges the classes (@davesnx)
- [FIX] Support `[%css]` inside `include struct ... end` (@davesnx)
- [FIX] Derive `[%keyframe]` and `[%styled.global]` interpolation custom-property names from their source, for example `Theme.spacing.md` becomes `--spacing-md-<hash>`, instead of using `--var-<hash>` (@davesnx)
- [FIX] Hash classes with the main module name rather than the file path, keeping class names stable across build contexts (@davesnx)
- [DOCS] Add an `@webref/css` coverage oracle that checks supported properties, at-rules, media features, and generated conformance tests in CI (@davesnx)
- [DOCS] Rewrite the documentation for static extraction, including the introduction, architecture, dune setup, `[%css]`, and `CSS.styles`; replace ReScript pages with a deprecation notice and use mlx syntax for OCaml examples (@davesnx)

## 0.61.0

- [BREAKING] Update to ppxlib.0.36
- [FIX] Stack overflow by adding upper bound on reason
- [BREAKING] Install reason.3.17.3

## 0.60.0

- [BREAKING] Transition property on `CSS.Transition.shorthand` function is now an optional argument (#499) (@zakybilfagih)
- [BREAKING] `CSS.gridTemplateColumns`, `CSS.gridTemplateRows`, `CSS.gridAutoColumns`, `CSS.gridAutoRows` now accepts `` `value of Track.t array `` (#502) (@zakybilfagih)
- [BREAKING] Rename `Track.t` `` `name `` to `` `lineNames ``  (#502) (@zakybilfagih)
- [FIX] False polar color space toString function (#501) (@zakybilfagih)
- [FIX] Unsupported feature string interpolation not supporting other than single interpolation syntax (#498) (@zakybilfagih)

## 0.59.0

- [BREAKING] Change entry point module `CSS` (from `CssJs`) on `styled-ppx.melange`, `styled-ppx.native` and `styled-ppx.rescript` (#490) (@davesnx)
- [FEATURE] Add support and interpolation for `zoom`, `will-change` and `user-select` properties (#489) (@davesnx)
- [FEATURE] Support content with interpolation #494 (@davesnx)
- [FEATURE] Support define CSS variables in global and use CSS variables in properties #492 (@davesnx)
- [FEATURE] Support overflow with 2 values
- [FEATURE] Make animation-name abstract (@davesnx)
- [FIX] Add 100 unsupported properties, which will render properly (#489) (@davesnx)
- [FIX] Inline all CSS.Var and CSS.Cascading in properties (#495) (@davesnx)
- [FIX] Color with support for rgba/hsla and others with calc/min and max (#495) (@davesnx)
- [FIX] Warning of kebab-case on emotion client side (#493) (@davesnx)

## 0.58.1

- [BREAKING] FontFamilyName.t is now a string (@davesnx)
- [FIX] Make unsafe calls from "Cascading" be camelCase to avoid emotion's warning #488 (@davesnx)
- [FIX] Keep classname when ampersand is at the end of the selector (@davesnx)
- [FIX] Fix fontFace in both melange and native (@davesnx)

## 0.58.0

- [FEATURE] Initial @container support #476 (@zakybilfagih)
- [FIX] Make selector nested maintain other selectors #486 (@davesnx)
- [BREAKING] Remove `Css` module, `styled_label` and friends #487 (@davesnx)
- [BREAKING] Merge styled-ppx.css and styled-ppx.emotion into styled-ppx.melange #487 (@davesnx)
- [BREAKING] Merge styled-ppx.css-native and styled-ppx.emotion-native into styled-ppx.native #487 (@davesnx)
- [BREAKING] Merge styled-ppx.css-native and styled-ppx.emotion-native into styled-ppx.native #487 (@davesnx)
- [BREAKING] Remove PseudoClass and PseudoClassParam #487 (@davesnx)
- Remove functor from Css_Js_Core #487 (@davesnx)
- Remove melange.js and melange.belt from styled-ppx.melange #487 (@davesnx)
- Remove server-reason-react.js and server-reason-react.belt from styled-ppx.native #487 (@davesnx)

## 0.57.1

- Remove public_name from alcotest_extra #484 (@davesnx)
- Fix nesting for selectors (and pseudo) in native #483 (@davesnx)

## 0.57.0

- Improvement for locations in both code-gen and error reporting by @davesnx in https://github.com/davesnx/styled-ppx/pull/456
- Support css min and max functions by @lubegasimon in https://github.com/davesnx/styled-ppx/pull/411
- Update docs by @zakybilfagih in https://github.com/davesnx/styled-ppx/pull/457
- update server-reason-react pin to main branch by @zakybilfagih in https://github.com/davesnx/styled-ppx/pull/460
- Native support for styled.{{tag}} by @zakybilfagih in https://github.com/davesnx/styled-ppx/pull/461
- Fix linear-gradient and radial-gradient  by @davesnx in https://github.com/davesnx/styled-ppx/pull/464
- Add getting started docs by @zakybilfagih in https://github.com/davesnx/styled-ppx/pull/459
- escape curly on remote markdown content by @zakybilfagih in https://github.com/davesnx/styled-ppx/pull/466
- Add Melange and native instructions by @davesnx in https://github.com/davesnx/styled-ppx/pull/465
- Global styles for native server on emotion by @pedrobslisboa in https://github.com/davesnx/styled-ppx/pull/468
- Style HTML tag by @pedrobslisboa in https://github.com/davesnx/styled-ppx/pull/467
- [emotion native] Fix nested pseudoelements by @davesnx in https://github.com/davesnx/styled-ppx/pull/470
- Transform with variable handle unsafe interpolation by @zakybilfagih in https://github.com/davesnx/styled-ppx/pull/471
- Add depext for @emotion/css >= 11.0.0 by @feihong in https://github.com/davesnx/styled-ppx/pull/473
- Add support for transition by @zakybilfagih in https://github.com/davesnx/styled-ppx/pull/472
- Fix animation codegen by @zakybilfagih in https://github.com/davesnx/styled-ppx/pull/475
- Fix error line number coming from parser by @zakybilfagih in https://github.com/davesnx/styled-ppx/pull/478
- Polish emotion-native by @davesnx in https://github.com/davesnx/styled-ppx/pull/481
- Rename `render_style_tag` to `get_stylesheet` (@davesnx)
- Docs: Explain show server rendered stylesheets work natively by @ManasJayanth in https://github.com/davesnx/styled-ppx/pull/480

## 0.56.0

- Improvement for locations in both code-gen and error reporting (#456) by @davesnx
- Support css min and max functions (#411) by @lubegasimon
- Update docs (#457) by @zakybilfagih
- Native support for styled.{{tag}} (#461) by @zakybilfagih
- background-clip: text support by @davesnx
- Fix linear-gradient and radial-gradient (#464) by @davesnx
- Rename emotion-hash into murmur2 and remove public testing cli by @davesnx
- Use server-reason-react from opam by @davesnx

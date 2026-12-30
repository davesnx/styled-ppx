# blocks-proto report

Worktree: `/home/me/workplace/davesnx/styled-ppx/.workplace/worktrees/blocks-proto` (branch `blocks-proto`, base main 2e34b334). No git writes.

## Incidents

- The worktree was first at `.workplace/docs/blocks-design/evidence/.workplace/worktrees/blocks-proto`. When it moved, my first baseline job lost its `cd` and ran `dune build` and five test aliases in the main checkout before I stopped it. Only the main checkout's `_build` changed; `git status` there shows no source changes.
- Promotion also rewrote the committed demo outputs `demo/melange/public/{main.js,styles.css}`.
- I copied `demo/melange/node_modules` (git ignores it) from the main checkout so that esbuild runs.

## Files changed (`git diff --numstat HEAD`)

| File | + | − |
|---|---|---|
| `packages/ppx/src/Css_file.re` | 192 | 534 |
| `packages/ppx/src/Hash_class.ml` | 6 | 224 |
| `packages/ppx/src/ppx.re` | 0 | 3 |
| `packages/ppx/src/generate.re` | 0 | 1 |
| `packages/generate/*` | 0 | 0 |

- Net in `packages/ppx`: −570 lines. Net in `packages/generate`: 0.
- Promoted test files: 169 files, +6,956 −7,707.
- Full test diff against main: `PROTO_TEST_DIFF.txt` (`git diff HEAD -- packages/ppx/test packages/generate/test`, 18,436 lines).

### Deleted

- Atomization: `group_declarations_by_property`, `atomize_rules`, `lower_atom`, the bundle, `atom_declaration`, `atom_has_value_interpolation`, `mint_empty_class`.
- In `Hash_class`: `class_and_namespace`, `class_name`, `css_safe_label`, `interpolation_name_prefix`, and the header comment.
- All `~label` plumbing in `ppx.re` and `generate.re`.

### Added

- `validate_rule`: keeps the bare-leading-pseudo, at-rule and subtree-escaping-interpolation errors that ran inside atomization.
- `Hash_class.block_class`: `css-` + `murmur2(module \0 scope \0 binding \0 content)`.
- A one-call `transform_rule_list`: `Transform.run` on the whole body with the block class, then the existing value transform.
- `interpolated_declarations`, which builds the variable seed with its selector and at-rule context.

## Commands and results

Every command ran with `OPAMSWITCH=/home/me/workplace/davesnx/styled-ppx PATH=/home/me/workplace/davesnx/styled-ppx/_opam/bin:$PATH`.

- **Baseline on main:** `dune build --root . @<t>` for the 10 Makefile `TEST_TARGETS` (test-parser, test-css-grammar, test-css-grammar-snapshot, test-ppx-native, test-ppx-snapshot-reason, test-css-support, test-runtime, test-murmur2, test-css-spec-parser, test-generate): all exit 0. `dune build --root .` failed only because esbuild was missing.
- **Prototype before promotion:** test-ppx-native, test-ppx-snapshot-reason and test-css-support exit 1 (169 cram files differ). The other 7 exit 0.
- **Final state:** `--auto-promote` on those three aliases, then a rerun of all 10: all exit 0.
- `dune build --root . @fmt` exits 0. `dune build --root .` (including the demo) exits 0.

## Classification

**Method.** I used `classify.ts` (next to this file): `node --experimental-strip-types classify.ts`, which reads a list of `run.t` files and their `run.t.corrected` siblings.

- Main's text is `git show HEAD:<run.t>`; the prototype's text is the promoted `run.t`.
- Each `CSS.make` site counts as one element with those classes.
- The checker takes the sheet from `$ cat *.css` output, or else from the `[@css "…"]` attributes. It rewrites selectors: `&` for the element's own classes, `@n` for the classes of other `CSS.make` sites.
- Per selector, it keeps the last declaration for each (at-rule context, property). It then compares the ordered list of declarations in each property family (`margin*`, `border*`, …), with variable names normalized.
- **Self-test:** `.a{margin-top:1px} .b{margin:0}` against `.c{margin:0;margin-top:1px}` is flagged, as expected.
- **Variable check:** a separate check compares the number of distinct `var(--…)` and `@property` names per test between main and the prototype. After the fix in (b) 3, they are equal in all 169 tests.

**Totals over 2,914 `CSS.make` sites:**

| Result | Sites |
|---|---|
| Same result | 2,866 |
| No class or rules on either side (empty markers, `CSS.make("")`) | 14 |
| Flagged | 34 |

### (a) Only class names and grouping changed, same result

This covers every changed test except the items in (b). The kinds of change:

- Labels are gone. Dev and production now give the same classes.
- One class per block instead of a list of atoms, and one `[@css]` string per block (its rules joined with `""`).
- Variable names lose the readable prefix (`--box-11ifi3f` becomes `--11ifi3f`). This also renames variables and keyframe names in `[%keyframe]` and `[%styled.global]` output.
- `[@css.bindings]` entries hold one class.

25 of the 34 flagged sites are checker artifacts, not result changes:

- **20 in `snapshot/reason/reason-cx-box-shadow-border.t`.** The sheet comes from `dune build` (module `Input`), and the `CSS.make` calls come from `standalone.exe` on `output.ml` (module `Output`). The class now includes the module name, so they differ by design. I read the sheet by hand: each block lists its declarations in main's atom order.
- **5 in the 4 `selector-class-interpolation-cross-module*.t` tests** (`-alias`, `-empty-marker`, `-mixed`, and the plain one). The referenced class lives in another module, so it never appears in this test's `CSS.make` list, and only its name changed (for example `&.css-xb6hrn-marker` becomes `&.css-zqj71e`).
- **4 in `empty-marker-identity.t`.** In the prototype, the dev and production sections produce the same classes, so the checker maps them to the index of an earlier site (`@1` instead of `@8`). These are index mismatches only.

### (b) The cascade result changes: 2 cases (5 flagged sites), plus 1 regression found and fixed

**1. `css-support/content.t` (3 sites, a hash collision).** Input `input.re` lines 108, 112 and 135:

```reason
[%css {|content: "\2026";|}];
[%css {|content: "\2726";|}];
[%css {|content: "…";|}];
```

- `packages/ppx/murmur2/murmur2.ml` gives one hash for these different non-ASCII strings: `css-hk17ng` on main, `css-1rqhmp8` in the prototype.
- Main dedups by class name, so it ships only `.css-hk17ng{content:"…"}`. The `✦` element shows `…`.
- The prototype dedups by text, so it ships both `.css-1rqhmp8{content:"…";}` and `.css-1rqhmp8{content:"✦";}`. The later rule wins, and all three elements show `✦`.
- Both results are wrong. The cause is the hash, not blocks.

**2. `css-support/empty-marker-identity.t`, production section (2 sites, a fix).**

- On main, `M.card` has `&.$(m) { color: green }`, and `N.panel` has `&.$(m) { color: green }` with its own `m`. The atom content is the same, so both get `css-1ct27kl`.
- The production sheet then has `.css-1ct27kl.css-1hfcgi6{color:green}` (from M) and `.css-1ct27kl.css-1x6ohry{color:green}` (from N). An element with `M.card` and `N.m` turns green from N's rule, and an element with `N.panel` and `M.m` turns green from M's rule.
- The prototype puts the module in the hash (`.css-oagqxo.css-a8j9pk` and `.css-adepf9.css-1sem5bw`), which removes this cross-module match.

**3. `css-support/minify-custom-property-collision.t` (a regression I caused, now fixed).** Input:

```reason
let common = backgroundColor => [%css {| background-color: $(backgroundColor); |}];
let clickable = backgroundColor => [%css {| &:hover { background-color: $(backgroundColor); } |}];
```

- My first variable seed was only the interpolated declaration text, so both blocks shared `--ov3le6`. `CSS.merge(common(red), clickable(blue))` would then put one inline key with the value blue, and the base background would turn blue.
- The same kind of variable merging showed in 5 more tests: `monorepo-cx-patterns.t`, `nested-interpolation-var.t`, `reason-cx-at-property-inherits-false.t`, `reason-cx-custom-property-collision.t` and `reason-sibling-interpolation-safe.t`.
- The fix: the seed now includes the rendered selector and at-rule context of each interpolated declaration, which is how main's atom seed worked. After the fix, the distinct `var()` and `@property` counts equal main in all 169 tests.

### (c) Broken or not done: 4 items

1. **Hash length.** The class is `css-` plus murmur2's variable 1–7 base36 characters, not the 6 characters that proposal 05 asks for.
2. **No collision check in `generate`.** The `content.t` case in (b) 1 shows the need: one class with two different rule texts ships silently.
3. **No error for a reference to a binding with two blocks** (proposal 08 C). The last arm wins, as on main. Input:

   ```reason
   let size = big => big ? [%css "width: 500px"] : [%css "width: 100%"];
   let row = [%css "& .$(size) { color: red }"];
   ```

   It gives `.css-1edi4zk .css-klv5oa{color:red;}` and `[@css.bindings [("Arms.size", "css-klv5oa"), …]]`. The first arm, `css-1ewk2mk`, is silently left out.
4. **Stale help text.** The `--minify` and `--env` doc strings in `packages/ppx/src/settings.re` still mention the `-<label>` suffix.

## Before/after example

Input:

```reason
let card = (color) => [%css {|
  display: flex;
  padding: 8px;
  color: $(color);
  &:hover { color: red; }
  @media (min-width: 768px) { padding: 16px; }
|}];
```

Main (built `standalone.exe` and `generate.exe` from the main checkout at 2e34b334):

```
CSS.make("css-k008qs-card css-hpgf8j-card css-kusjgz-card css-mngo80-card css-1oha8tn-card",
         [("--color-1a279q8", CSS.Types.Color.toString(color))])

@property --color-1a279q8{syntax:"*";inherits:false;}
.css-k008qs-card{display:flex;}
.css-hpgf8j-card{padding:8px;}
.css-kusjgz-card{color:var(--color-1a279q8);}
.css-mngo80-card:hover{color:red;}
@media (min-width: 768px) {.css-1oha8tn-card{padding:16px;}}
```

Prototype:

```
CSS.make("css-1pbua1b", [("--1a279q8", CSS.Types.Color.toString(color))])

@property --1a279q8{syntax:"*";inherits:false;}
.css-1pbua1b{display:flex;padding:8px;color:var(--1a279q8);}.css-1pbua1b:hover{color:red;}@media (min-width: 768px) {.css-1pbua1b{padding:16px;}}
```

Styled component (`reason-dynamic.t`): main has 3 rules and 2 classes (`css-fhnx1u-DynamicComponent css-k008qs-DynamicComponent`). The prototype has 1 rule and 1 class:

```
.css-wrg76x{color:var(--1uix7by);display:flex;background-color:var(--1ks2xuv);}
```

## Demo

- `dune build --root .` builds the Melange bundle (esbuild) and `public/styles.css`, and `dune exec --root . demo/melange/print.exe` (native SSR) runs.
- Every class in the SSR markup has a rule in the sheet.
- The native SSR and the Melange bundle use the same class strings for the shared blocks (`css-1x10c4e`, `css-1k9y3zv`, `css-1kvb6zd`, `css-1k7kr5w`, `css-14oaakb`, `css-1a14vet`, `css-pnt4ty`, `css-12nx4p7`, `css-myzpls`).
- I rendered `index.html` in headless Chromium, served on localhost, for main's committed `public/` files and for the prototype's. On all 8 styled elements, computed `display`, `color`, `padding`, `border-top`, `background-color`, `font-size` and `animation-name` are equal. Only the keyframe name hash differs (`keyframe-1kt58w0` against `keyframe-1bwl2l1`), because the variable names inside the keyframe body changed.
- The browser run needed to go outside the sandbox, because the sandbox blocks Chromium's `socket()` call.

## Proposal defaults used, and where they did not work

- **04 A (one class per literal): used.** Branch arms get one class each. A function body is one block, with values in variables. A named empty literal keeps a marker class with no rule (`marker_class` hashes the module, scope and name). An unnamed empty literal gives `""`.
- **05 A (module + scope + binding + content): used.** Content is the source rules as `Render` prints them, with interpolations as `$(path)`. Two things the proposal does not cover:
  - Inline blocks with no `let` use `""` as the binding.
  - Twins with one basename get the same class (checked in the demo, native against Melange).
  - Not done: the 6-character length and the `generate` collision check (see (c)).
- **06 A (flattened, as written): used.** I emit one `[@css]` string per block and key the per-file dedup on the block text. A choice the proposal leaves open: the rules of a block are joined with `""`, so in the dev sheet each block is one line.
- **07 A + C: used, with one change.** Proposal 07 calls the seed "the interpolated declarations". With the declaration text alone, separate blocks shared variables (see (b) 3). The seed now also includes the selector and at-rule context.
  - The readable prefix is dropped in all modes, including keyframes and globals.
  - A choice the proposals do not cover: the `@property{inherits:false}` check is now done per top-level source rule, and the `&`-locality test walks into nested rules, because there are no atoms now to give each declaration its full selector.
- **08 A, F, H: used.** `$(b)` and `.$(b)` resolve to one class. The cross-module sentinel path is unchanged, and `generate` needs no change, because a binding is now one class. The specificity drop is accepted.
  - Not done: C, the build error for a binding with two blocks (see (c) 3).
- **12 A: used.** `~label` is removed at `ppx.re` (static styled components) and `generate.re` (dynamic ones). The one-string-body rule and the `className` handling are unchanged. `[%styled.global]` and `[%keyframe]` are unchanged, except that variable names lose the readable prefix.
- **`[%cx]`:** nothing to do. The ppx on main does not expand it, and the cram output keeps it unchanged.

## Not verified

- **OCaml 4.14:** not compiled. No 4.14 switch exists on this machine. The new code uses only stdlib functions from 4.10 or earlier (`List.concat_map`, `Option.value`).
- **`CSS.merge` order between two blocks:** not checked. No cram test in this repository merges two `[%css]` blocks with conflicting properties, and the checker evaluates each `CSS.make` site alone. Cascade changes between merged blocks are therefore not measured.
- **The checker's own accuracy:** it simplifies the cascade. It ignores specificity ties between different selector keys (for example `&:hover` against `&.$(x)`) and groups properties by the first segment of their names. The specificity drop from proposal 08 is visible only in its `refs` lines (45 sites with `.$()` references; all of them have the same result).
- **Browser states:** I checked only the default state at the default viewport. Hover, focus and container-query states are not covered.
- **Size:** I did not measure bytes (CSS, JS or HTML).
- **The monorepo:** not touched or built against.

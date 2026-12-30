# blocks-proto, step 2: dependency order in `generate`, payload only

Worktree: `/home/me/workplace/davesnx/styled-ppx/.workplace/worktrees/blocks-proto` (branch `blocks-proto`, base main 2e34b334, on top of the step-1 block changes in `PROTO_REPORT.md`). No git writes.

## Answer

Yes.

- The ppx runs compiler-libs `Depend` (the code `ocamldep -modules` uses) on its own output, and writes the referenced module names and the dune `library-name` cookie into `[@@@css.config]`.
- `generate` reads only the `[@@@css*]` attributes. It orders libraries, then modules, with the `ordered-sheet` resolution rules, and fails on a cycle with the cycle named.

**Cost:**
- Code: about +305 lines in `packages/generate`, +215 in `packages/ppx`, +44 in `packages/css-extraction`.
- `generate` time: +0.06–0.09 s on a 6,000-file synthetic input (0.26–0.29 s on main, 0.31–0.38 s with ordering).
- ppx time: `Depend` adds roughly 3–20 ms per run on a 1,627-line file (noisy).

## Files changed in this step

Counts are against the step-1 state, read from `git diff --numstat HEAD` minus the step-1 numbers; new files are counted whole.

| File | Change |
|---|---|
| `packages/ppx/src/Module_deps.ml` (new) | +154 |
| `packages/ppx/src/ppx.re` | about +45 −17: library cookie, config entries, `[@@@css.classes]` emission |
| `packages/ppx/src/Css_file.re` | about +32: records (class, rule text, source) per block; `get` returns rules and class entries |
| `packages/ppx/src/dune` | +1 (`compiler-libs.common`) |
| `packages/css-extraction/css_extraction.ml` / `.mli` | +34 / +10: `css.classes` attribute and codec; config keys `library-name`, `deps`, `deps-outside-opens`, `opens`, `opens-local` |
| `packages/generate/order.ml` (new) | +133: Tarjan components and a Kahn sort that returns `Error cycles` |
| `packages/generate/generate.ml` | +218 −46: payload fields in `harvest`, `module_of_filename` fix, `order_modules`, `order_by_dependency`, `check_class_collisions`, `run` changes |
| `packages/generate/dune` | +1 −1 (`modules generate order`) |
| New cram tests in `packages/ppx/test/css-support/` | `generate-dependency-order.t`, `generate-merge-dependency.t`, `generate-class-collision.t` |
| Promoted test changes | 159 files; full diff before promotion in `PROTO_ORDER_TEST_DIFF.txt` (6,098 lines) |
| Demo outputs | `demo/melange/public/main.js`, `styles.css` (unchanged by this step; changed in step 1) |

### Reused from `ordered-sheet` (copied by hand from worktree `sheet-fixes`, 6faa42a8)

- `Order.components` (Tarjan).
- The `references`, `without_open_scopes` and `scan_opens` AST walkers, moved into the ppx as `Module_deps`.
- Module resolution by longest shared directory prefix, where a tie gives no edge.
- Library edges: a module held by exactly one other group, or else the capitalized library name (wrapped alias).
- The `library-name` cookie handler and the directory fallback for files without a cookie.
- Its four fixes:
  - **Reason/mlx file names:** `module_of_filename` takes the basename up to the first `.`, so `app.re.pp.ml` is `App`.
  - **CSS-less files:** they now write `[@@@css.config]` with library and deps whenever either exists.
  - **Cycle breaker:** replaced, because a cycle is now a hard error.
  - **`open`:** see the approximation list.

### Dropped

- Atom sort keys, tiers, merge edges and `--order source`.
- `first_lines` and the per-edge reference counts. The cycle error names the modules on the cycle, not the referencing line.

## Commands and results

Every command ran with `OPAMSWITCH=/home/me/workplace/davesnx/styled-ppx PATH=/home/me/workplace/davesnx/styled-ppx/_opam/bin:$PATH`.

**Before promotion**, `dune build --root . @<t>`:

| Target | Exit |
|---|---|
| test-parser | 0 |
| test-css-grammar | 0 |
| test-css-grammar-snapshot | 0 |
| test-ppx-native | 1 |
| test-ppx-snapshot-reason | 1 |
| test-css-support | 1 |
| test-runtime | 0 |
| test-murmur2 | 0 |
| test-css-spec-parser | 0 |
| test-generate | 1 |

**After `--auto-promote` and a rerun:** all 10 exit 0. `dune build --root . @fmt` exits 0, and `dune build --root .` (with the demo) exits 0.

**What changed in the 159 promoted files** (checked by filtering the diff; the full text is in `PROTO_ORDER_TEST_DIFF.txt`):

1. **New attributes in every ppx output:** `[@css.config [("deps", …)]]` and `[@css.classes […]]`. In 2 tests `opens` and `deps-outside-opens` are added; in 4 tests `opens-local`.
2. **New `--log info` lines** in `log-flags.t`: `library order: …` and `order: …`.
3. **One sheet-order change**, in `empty-marker-identity.t`.
   - `bare.ml` has no relation to `m.ml`, `n.ml` or `box.ml`. It now comes first, sorted by path, where it used to come last by input order.
   - `N` still comes after `M`; it depends on `M` through the synthetic `let _ = M.m`.
   - This changes no cascade result: `Bare` shares no classes with the others.
4. **No other sheet text changed.**

**Error-path tests:** my first version changed 12 of them. `Depend` raises `Location.Error` on `[%ocaml.error]` nodes, which turned embedded errors into hard ppx failures. `Module_deps.references` now catches that and returns no deps (the file fails to compile anyway). After the fix, no error test changes.

**Twin outputs:** a first version wrote the full path into `[@@@css.classes]`, so a native and a Melange copy of one module differed (`empty-marker-identity.t`, `diff prod/m.ml native/m.ml`). The source is now the basename, and the copies are byte-identical again.

### New tests, with RED evidence from main's `generate`

The RED runs use main's `generate.exe` from the main checkout's `_build`, built at 2e34b334. Script: `/tmp/claude-2020/-home-me-workplace-davesnx-styled-ppx/f3195aa1-9d5c-4800-8cb2-f0c9d9c665d4/scratchpad/red.sh`.

**`generate-dependency-order.t`.** `app.re` is `let card = [%css "color: blue"]; let _ = Base.box;` and `base.re` is `let box = [%css "color: red"];`.
- `styled-ppx.generate --log info app.ml base.ml` prints `order: .: Base, App`, then `.css-jhik82{color:red;}` before `.css-7fwxx7{color:blue;}`.
- Main's `generate` on the same files writes blue first (input order).
- The second half writes `a.ml` with `deps B` and `b.ml` with `deps A`. Output: `styled-ppx: dependency cycle among modules: A (a.ml) -> B (b.ml) -> A (a.ml)`, exit 1.

**`generate-merge-dependency.t`.** `base.re` is `let box = [%css "color: red; padding: 4px"];` and `app.re` is `let card = CSS.merge(Base.box, [%css "color: blue"]);`.
- Both command-line orders give `.css-16vj8tl{color:red;padding:4px;}` and then `.css-7fwxx7{color:blue;}`. `App`'s block is later, so blue wins.
- Main with `app.ml base.ml` writes blue first, so red wins.

**`generate-class-collision.t`.** The input is `let _ = [%css {|content: "…";|}]; let _ = [%css {|content: "✦";|}];`. murmur2 gives both blocks `css-1rqhmp8`.
- Output: `styled-ppx: class css-1rqhmp8 is used by two different blocks: input.ml:1 (in input.ml) and input.ml:2 (in input.ml). Rename one of the bindings.`, exit 1.
- Main ships both rules silently, exit 0.
- The second half: the same block in `twin.ml` and `native/twin.ml` passes.

## Payload format

### `[@@@css.config [(key, value); …]]`

The values are space-separated module names.

| Key | When present | Value |
|---|---|---|
| `env` | `--minify` / production | `production` |
| `library-name` | dune passed the cookie (library stanzas only) | the library name |
| `deps` | the file references any module | the `Depend` free module names of the ppx output, with the synthetic `let _ = M.x` dependency items included. The same set `ocamldep -modules` reports, minus names added by later ppxes. |
| `deps-outside-opens` | the file has any `open` / `include` / `M.(…)` | the same, computed with every open scope cut |
| `opens` | the same | the heads of the opened or included modules |
| `opens-local` | an opened module is defined in the same file | `true` |

The ppx emits the attribute whenever any key applies, so CSS-less files report their library and deps too.

### `[@@@css.classes [(class, rule_index, source); …]]`

One entry per block. `rule_index` points into the file's `[@@@css]` list; `source` is `basename:line`.

### Real example

From the demo build (`ocamlc -stop-after parsing -dsource -impl …`):

```
_build/default/demo/melange/print.re.pp.ml
[@@@css.config [("deps", "App Buffer CSS Js React ReactDOM Stdlib")]]
[@@@css ".css-1ddc7be{display:flex;…;flex:1;}"]
[@@@css.classes [("css-1ddc7be", 0, "print.re:6")]]

_build/default/demo/melange/lib/native/app.re.pp.ml
[@@@css.config [("library-name", "lib_native"); ("deps", "Js Main React Stdlib")]]

_build/default/demo/melange/lib/js/.melange_src/app.re.pp.ml
[@@@css.config [("library-name", "lib_js"); ("deps", "Main")]]
```

From a cram test with opens (`reason-styles-jsx-lowering.t`): `("opens", "Cn2")`, `("deps-outside-opens", "CSS Foo ReactDOM")`.

### Size

- **`deps`:** 30–90 bytes per file in the demo; it lists every referenced module, including stdlib and runtime modules.
- **`css.classes`:** about 50–60 bytes per block. In `all-interpolations.t` (1,627 lines of Reason) the printed `[@@@css.classes]` is 30,875 bytes, against 40,055 bytes of `[@@@css]` rule text; the config is 33 bytes. The binary `.pp.ml` stores it more compactly; not measured.

## How the ppx computes the list, and what it over- or under-approximates

The list is computed in `ppx.re` `impl`, after the styled-ppx expansion of the whole file: `Module_deps.config_entries(dep_items @ str)`. This runs `Ppxlib.Selected_ast.To_ocaml.copy_structure`, then `Depend.add_implementation`.

### Over-approximates

1. Every referenced name, including stdlib, runtime (`CSS`, `React`, `Js`) and modules of other libraries. `generate` keeps only names that are input modules (module edges) or library holders and aliases (library edges); the rest are ignored.
2. **`open M` then a bare `N`:** `Depend` reports `N` even when it is `M.N`.
   - Module edges: `N` resolves to an input module named `N` if one exists, which can be a false edge.
   - Library edges use `deps-outside-opens` when an opened head is an input module or is defined in the file (the `ordered-sheet` fix).
3. A name that several input modules share resolves to the one with the longest shared directory prefix, so it can pick the wrong one.

### Under-approximates

4. **Names that later ppxes add.** They run after styled-ppx's whole-file pass.
   - Measured on the demo against `ocamldep -modules` on the same `.pp.ml` files: 4 of 6 files match exactly. `client.re` misses `React`, and `lib/js/app.re` misses `Js React` (both added by reason-react-ppx / melange.ppx).
   - Here these are external modules, so no ordering edge was lost. A later ppx that inserts a reference to a user module would lose an edge.
5. **`deps-outside-opens` cuts every open scope,** not only the scopes of shadowing opens (as `ordered-sheet` did, because the ppx does not know the input modules). In a file that opens an input module, a real library reference that appears only under some other open (for example `open Belt` and then a module of another library) is lost.
6. **Ties give no edge.**
   - A module name held by two groups gives no library edge (the `ordered-sheet` rule). This happens when native and Melange copies of one library go into one `generate` run. On the demo with all 6 files, `Print -> App` gets no library edge, because `App` is in both `lib_js` and `lib_native`. The library order then falls back to path order (`., .melange_src, lib_js, lib_native`).
   - The demo's own rule passes only the native files (`glob_files_rec` skips `.melange_src`), and there `Print` comes after `lib_native` correctly.
   - A module tie at equal directory distance also gives no edge.
7. **Files with an `[%ocaml.error]` node** report no deps (see above).
8. **Executables and `melange.emit`** get no `library-name` cookie. They group by directory (`..` for `demo/melange/print.re` as seen from `public/`).

### Handled correctly

9. Module aliases (`module X = Other.Y`), functor applications and arguments, first-class modules and `include`. `Depend` reports the head module in each case, and modules bound locally are not reported.
10. Cross-module `$(M.x)` selector references: the synthetic `let _ = M.x` items are included, so the referenced module always becomes a dependency.

### Cycle policy

A cycle at either level is a hard error naming the cycle. A false edge from items 2 or 3 can therefore now fail a build that `ordered-sheet` would have warned about. `ordered-sheet` dropped one false library cycle in the monorepo app sheet (ahkit <-> ahkitAnalytics, per proposal 10). That cycle came through `open` (item 2), which the `deps-outside-opens` rule targets; whether it still fires here is not verified.

## Verification against dune's data and on the demo

- **`dune describe workspace --with-deps demo/melange`** fails: "No rule found for packages/runtime/melange/Alias.pp.ml". I used `ocamldep -modules -impl` on the same 6 `.pp.ml` files instead (the command dune runs). The results are under item 4 above.
- **The demo's own sheet rule** (`dune build --root . @demo/melange/static`) logs `library order: lib_native, ..`, `order: lib_native: Main, App`, `order: ..: Print`. This matches `ocamldep`: `App` needs `Main`, and `Print` needs `App`. The sheet equals `demo/melange/public/styles.css`.
- **Input-order independence:** two runs over all 6 demo files in opposite input orders give byte-identical sheets.
- **Large input:** 6,000 synthetic files in 50 libraries, each with deps on up to 3 earlier modules and 4 blocks, passed in reverse dependency order. The prototype sheet respects all 17,246 module edges; main's sheet (input order) violates all 17,246. Check script: `checkorder.ts` in the scratchpad.

## Run time

**`generate`.** The largest input I have is synthetic: 6,000 files and 24,000 blocks (scripts `synth.ts` and `timing.sh` in the scratchpad). `/usr/bin/time`, 3 runs each:

| Binary | Elapsed | User | Max RSS |
|---|---|---|---|
| main `generate.exe` | 0.26 / 0.27 / 0.29 s | 0.22–0.25 s | 53 MB |
| prototype `generate.exe` | 0.33 / 0.31 / 0.38 s | 0.29–0.35 s | 62–66 MB |

**ppx (`standalone.exe`),** 20 runs per binary on `all-interpolations.t/input.re` (1,627 lines), 3 rounds:

| Binary | Per run (3 rounds) |
|---|---|
| main | 63 / 64 / 54 ms |
| prototype with `Depend` | 86 / 74 / 76 ms |
| prototype with `Depend` stubbed out | 72 / 63 / 73 ms |

`Depend` costs about 3–20 ms per run on this file. The noise is of the same size. For the stubbed run I edited `Module_deps.ml` temporarily and restored it (verified).

## Not verified

- **OCaml 4.14:** not compiled; no 4.14 switch here. `Depend.free_structure_names`, `Depend.add_implementation` and `Depend.String.Map` exist in 4.14 compiler-libs, and the `ordered-sheet` branch used the same calls, but I did not build it.
- **The monorepo:** no real large input. I did not run on the monorepo or its `spx638-base` build, so ordering changes, false cycles and timing at real scale are not measured.
- **mlx files:** not tested; only `.re.pp.ml` names are exercised (the demo).
- **`dune describe --with-deps`:** could not run on this workspace (Melange rules); `ocamldep` stands in for "dune's own data".
- **Binary `.pp.ml` payload size:** not measured; only the printed size.
- **Cascade effects:** I did not rerun the computed-style comparison or the behavior model on a dependency-ordered sheet (proposal 10, facts 8 and 10).
- **The ahkit/ahkitAnalytics false library cycle:** whether `deps-outside-opens` avoids it (and so whether the hard cycle error fires there) is not checked.

# blocks-proto, step 3: library order instead of module order

Worktree: `/home/me/workplace/davesnx/styled-ppx/.workplace/worktrees/blocks-proto` (branch `blocks-proto`, all uncommitted). No git writes.

Rule: libraries in dependency order, files by path inside a library, source order inside a file.

## Answer

The order rule needs **no code in `generate`**. Main already keeps it, as long as the dune rule lists one glob per library, in dependency order. The minimum against main for blocks, the collision check and this rule is:

- step 1 (blocks) as before,
- `[@@@css.classes]` (ppx side and codec),
- `check_class_collisions` in `generate` (+37 lines),
- one new cram test that pins the order (`packages/generate/test/library-order.t`).

## How main orders files

`git show main:packages/generate/generate.ml`:

- `parse_args` (lines 394-420) keeps every non-flag argument in command-line order (`parse (arg :: acc)`, then `List.rev acc`, lines 416-417).
- `run` (lines 284-292) reads the files with `List.filter_map` over `input_files`, in that order. Nothing sorts them.
- Rules are collected per file in attribute order (`harvest_structure`, line 155 `List.rev !rules`), then concatenated in file order (lines 300-333, `List.rev !resolved_rules` at line 360).
- Dedup keeps the first occurrence of an identical rule text (lines 358-367).

So main's order is: **argument order across files, source order inside a file**. It has no idea of libraries or paths. Library order and path order come only from the arguments.

What dune passes (checked in a scratch project, dune 3.24.2, `/tmp/claude-2020/-home-me-workplace-davesnx-styled-ppx/f3195aa1-9d5c-4800-8cb2-f0c9d9c665d4/scratchpad/globorder`):

```
(deps (glob_files_rec zlib/*.txt) (glob_files alib/*.txt))  -> zlib/a.txt zlib/b/a.txt zlib/c.txt zlib/y.txt alib/b.txt alib/m.txt
(deps (glob_files alib/*.txt) (glob_files_rec zlib/*.txt))  -> alib/b.txt alib/m.txt zlib/a.txt zlib/b/a.txt zlib/c.txt zlib/y.txt
```

`%{deps}` keeps the order of the `deps` entries, and each glob expands sorted by full path. So a rule with one glob per library, listed in dependency order, gives the rule exactly. Main's behaviour is kept unchanged.

## Removed

- `packages/ppx/src/Module_deps.ml` (154 lines) and `compiler-libs.common` in `packages/ppx/src/dune` (file now equal to main).
- `packages/generate/order.ml` (133 lines); `packages/generate/dune` now equal to main.
- In `generate.ml`: `order_modules`, `order_by_dependency`, `group_key`, `cycle_message`, the harvest fields `library`, `deps`, `deps_outside_opens`, `opens`, `opens_local`, the `config` list rewrite, and the `run` restructure. I restored main's file and added only the collision check.
- The `module_of_filename` change (basename up to the first `.`). It served module resolution. Main's version stays, so `app.re.pp.ml` still maps to `App.re` for the cross-library hint; that is main's existing behaviour, not a regression.
- In `ppx.re`: the `library-name` cookie handler, `Module_deps.config_entries`, and the new config logic. Main's `config_items` (env only, only when the file has rules or bindings) is back.
- In `css_extraction.ml/.mli`: the keys `library-name`, `deps`, `deps-outside-opens`, `opens`, `opens-local`.
- `packages/generate/test/log-flags.t/run.t` is back to main (no `library order:` / `order:` lines).
- Cram tests `generate-dependency-order.t` and `generate-merge-dependency.t` (deleted; they pinned module edges).

## Kept

- `[@@@css.classes [(class, rule_index, source); ...]]`, emitted by `Css_file.get` / `ppx.re`, codec in `css_extraction.ml/.mli` (`classes_attribute`, `decode_classes_payload`, `classes_attribute_name`).
- `check_class_collisions` in `generate.ml`. It reads, per file, the `[@@@css.classes]` entries and the file's `[@@@css]` rule list. For each entry it takes rule `rule_index` as the block's text and fails when one class name already has a different text. `source` is used only for the message.
- It compares the **unresolved** rule text (with sentinels). The sentinel index is global, so equal unresolved texts resolve equally; this avoids the restructure of `run` that step 2 needed.
- Cram test `generate-class-collision.t` (only change: no `deps` config line in the ppx output).

Why `[@@@css.classes]` is still needed: `[@@@css]` alone does not say which class a rule belongs to. Rules for keyframes, globals and `@property` sit in the same list, and a block can start with `@media`. Without the attribute, `generate` would have to parse class names out of CSS text. `[@@@css.bindings]` does not cover it either: anonymous blocks (`let _ = [%css ...]`, the collision test) have no binding.

## New test: `packages/generate/test/library-order.t`

An inner dune project with no ppx: `.ml` files that carry `[@@@css]` directly, and one rule:

```
(deps (glob_files_rec zlib/*.ml) (glob_files_rec alib/*.ml))
```

It pins:
- two libraries: `zlib` comes before `alib` because the rule lists it first, although `alib` sorts first;
- three files in `zlib` (`a.ml`, `b/c.ml`, `d.ml`, created in reverse): path order;
- two blocks in `zlib/a.ml`: source order (`.z-a-2` before `.z-a-1`).

RED evidence: with `generate` changed to sort its input globally (`List.sort compare input_files`), the test fails and `.a-a` moves to the top. Restored after the check (`cmp` against the backup), then green.

It sits in `packages/generate/test` (alias `test-generate`, not gated on OCaml 5.4), since it uses no ppx.

## Line counts against main

`git diff --stat main` (code and demo):

| File | Change |
|---|---|
| `packages/ppx/src/Css_file.re` | +224 −535 (step 1 blocks; about 34 of the added lines are `block_classes` and the `get` index for `[@@@css.classes]`) |
| `packages/ppx/src/Hash_class.ml` | +6 −224 (step 1) |
| `packages/ppx/src/ppx.re` | +13 −5 (step 1 label removal; `classes_items`) |
| `packages/ppx/src/generate.re` | −1 (step 1) |
| `packages/css-extraction/css_extraction.ml` | +29 (`classes_attribute`, `decode_classes_payload`) |
| `packages/css-extraction/css_extraction.mli` | +5 |
| `packages/generate/generate.ml` | +37 (collision check) |
| `packages/generate/dune`, `packages/ppx/src/dune` | 0 (equal to main) |
| `demo/melange/public/main.js`, `styles.css` | 32 / 63 changed (step 1) |

Code total: 9 files, +345 −829.

By package: `packages/ppx/src` +243 −765; `packages/css-extraction` +34; `packages/generate` +37 (plus the 43-line test).

Tests: `git diff --shortstat main -- packages/ppx/test`: 169 files, +10125 −7695 (step 1 snapshot changes plus `[@css.classes]` lines). Whole tree: 178 files, +10470 −8524.

Untracked new files (excluding report files and `classify.ts` from earlier steps):
- `packages/generate/test/library-order.t/run.t` (43 lines)
- `packages/ppx/test/css-support/generate-class-collision.t/run.t` (29), `input.re` (2)

## Checks

All run from the worktree with `OPAMSWITCH=/home/me/workplace/davesnx/styled-ppx PATH=/home/me/workplace/davesnx/styled-ppx/_opam/bin:$PATH`.

Before promotion (`dune build --root . @<alias>`): `test-generate` 0, `test-css-support` 1, `test-ppx-native` 1, `test-ppx-snapshot-reason` 1.

Every diff line in those three failures was one of:
1. removal of `[@css.config [("deps", ...)]]` (or `opens`, `deps-outside-opens`, `opens-local`) lines;
2. `[@css.config [("env", "production"), ("deps", ...)]]` becoming `[@css.config [("env", "production")]]`, and multi-line config blocks collapsing;
3. `empty-marker-identity.t`: `bare.ml`'s rule moves back to last, the input order (step 2 had put it first by path). This is main's argument-order behaviour.

Promoted with `dune build --root . @test-ppx-native @test-ppx-snapshot-reason @test-css-support @fmt --auto-promote` (exit 1, as expected while promoting). `@fmt` reformatted one `Printf.sprintf` line in `check_class_collisions`.

After promotion:

| Command | Exit |
|---|---|
| `dune build --root . @test-parser` | 0 |
| `dune build --root . @test-css-grammar` | 0 |
| `dune build --root . @test-css-grammar-snapshot` | 0 |
| `dune build --root . @test-ppx-native` | 0 |
| `dune build --root . @test-ppx-snapshot-reason` | 0 |
| `dune build --root . @test-css-support` | 0 |
| `dune build --root . @test-runtime` | 0 |
| `dune build --root . @test-murmur2` | 0 |
| `dune build --root . @test-css-spec-parser` | 0 |
| `dune build --root . @test-generate` | 0 |
| `dune build --root . @fmt` | 0 |
| `dune build --root .` | 0 |

Note: `dune promote --root .` is not an option in dune 3.24 (`unknown option '--root'`); use `--auto-promote` on the build.

OCaml 4.14: not compiled (no 4.14 switch). The new code uses `List.concat_map` (4.10), `List.nth_opt` (4.05) and `Hashtbl`; no 5.x-only stdlib.

## What the rule cannot express, and surprises

- **Library order lives in the build rule, not in styled-ppx.** The user must list one glob per library, in dependency order, by hand. A single `glob_files_rec` over a tree (as the demo does: `(glob_files_rec ../*.pp.ml)`) gives global path order, so library order is then path order. Dune has no expansion that yields "the transitive library closure in dependency order"; a rule writer must keep the list in sync with `(libraries ...)`.
- **Inside a library, path order is not dependency order.** If `a.ml` uses `CSS.merge(B.box, ...)` from `b.ml` in the same library, `B`'s blocks come after `A`'s. The rule accepts this by design.
- **Dedup is first-occurrence.** An identical rule text emitted by two libraries sits at the first library's position. That matches the rule, since the earlier library is the dependency.
- **Executables and `melange.emit`** files are just more globs; their place is wherever the rule lists them.
- **Native and Melange copies** of one library in one run: twin blocks have equal text, so the collision check passes them (pinned in `generate-class-collision.t`).
- Surprise: dune sorts `glob_files_rec` by full path string, so `zlib/b/a.txt` sits between `zlib/a.txt` and `zlib/c.txt` (not all files of a directory before its subdirectories).

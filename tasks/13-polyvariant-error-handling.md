# 13 — Polyvariant Error Handling in Combinators

**Priority**: High  
**Effort**: Large  
**Scope**: `css-grammar` core + PPX error rendering boundary

## Summary

Replace the stringly-typed error handling in `Combinators.re` with structured
polyvariant errors. The current approach constructs English error messages at
every error site, then reverse-engineers structured info (expected values, got
values) by parsing quoted substrings out of those messages. This is fragile,
has known hacks (filtering `"$"` interpolation tokens), and couples error
formatting to combinator logic.

The goal: error sites produce structured data, combinators compose it
mechanically, and rendering to human-readable strings happens once at the
boundary.

## What to Remove

All in `packages/css-grammar/lib/Combinators.re`:

| Function | Lines | Purpose |
|----------|-------|---------|
| `extract_expected_value` | 34–46 | Parse first quoted substring from English error |
| `contains_substring` | 48–60 | Naive substring search for "got"/"Got" |
| `extract_all_quoted_values` | 62–74 | Extract all quoted substrings |
| `extract_expected_values` | 76–89 | Dispatch between single/all extraction |
| `extract_got_value` | 91–104 | Parse last quoted substring |
| `max_expected_values` | 106 | Constant for truncation |
| `split_at` | 108–119 | List split helper |
| `format_expected_values` | 121–145 | English formatting of expected list |
| `create_error_message` | 147–164 | Build final error with Levenshtein hint |
| `dedupe_preserve_order` | 166–178 | Dedup helper |
| `process_error_messages` | 180–205 | Central error aggregation (string surgery) |

Also note: the `~expected_from_rules` parameter of `process_error_messages`
(line 180) is accepted but **never used** in the function body — dead code.

## Design

### 1. Define Structured Error Type

In `packages/css-grammar/lib/Rule.re`, replace:

```reason
type error = list(string);
type data('a) = result('a, error);
```

With polyvariant errors:

```reason
type error = [
  | `Expected_token(string, string)        /* (expected, got) */
  | `Expected_one_of(list(string), string) /* (options, got) */
  | `Invalid_unit(string, string)          /* (unit_kind, bad_unit) */
  | `Expected_type(string)                 /* e.g. "integer", "percentage" */
  | `Type_mismatch(string, string)         /* (expected_type, got_type) */
  | `Unexpected_end_of_input
  | `Unexpected_trailing(string)
  | `No_match(string)                      /* fallback with raw description */
  | `At_least_one_required
];

type data('a) = result('a, list(error));
```

Polyvariants are extensible — modules can introduce additional variants without
changing this definition, and they unify at use sites.

### 2. Update Error Construction Sites

Each site that currently builds an English string switches to a variant:

| File | Current | New |
|------|---------|-----|
| `Rule.re` `Pattern.expect` | `Error(["Expected '" ++ humanize(x) ++ "' but instead got '" ++ humanize(y) ++ "'."])` | `` Error([`Expected_token(humanize(x), humanize(y))]) `` |
| `Css_value_types.re` | `Error(["Expected 'X' but instead got 'Y'."])` | `` Error([`Expected_token(x, y)]) `` |
| `Css_value_types.re` | `Error(["Invalid length unit '" ++ dim ++ "'."])` | `` Error([`Invalid_unit("length", dim)]) `` |
| `Css_value_types.re` | `Error(["Expected an integer, got a float instead."])` | `` Error([`Type_mismatch("integer", "float")]) `` |
| `Modifier.re` | `Error(["should match at least one"])` | `` Error([`At_least_one_required]) `` |

### 3. Simplify `xor` / `xor_with_expected`

Replace the `process_error_messages` call with direct aggregation:

```reason
let collect_expected = (errors: list(list(error))) =>
  errors
  |> List.concat_map(List.filter_map(fun
    | `Expected_token(expected, _) => Some(expected)
    | `Expected_one_of(options, _) => Some(String.concat(", ", options))
    | _ => None
  ))
  |> dedupe;

let collect_got = (errors: list(list(error))) =>
  errors
  |> List.concat
  |> List.find_map(fun
    | `Expected_token(_, got) => Some(got)
    | `Expected_one_of(_, got) => Some(got)
    | _ => None
  );
```

No string parsing, no substring search, no hack to filter `"$"`.

### 4. Create Error Rendering Module

New file or section in `packages/css-grammar/lib/Error_fmt.re`:

```reason
let render = (error: error) =>
  switch (error) {
  | `Expected_token(expected, got) =>
    "Expected '" ++ expected ++ "' but instead got '" ++ got ++ "'."
  | `Expected_one_of(options, got) =>
    let formatted = format_options(options);
    "Invalid value: '" ++ got ++ "'. Expected " ++ formatted ++ "."
    ++ maybe_did_you_mean(got, options)
  | `Invalid_unit(kind, unit) =>
    "Invalid " ++ kind ++ " unit '" ++ unit ++ "'."
  | `Type_mismatch(expected, got) =>
    "Expected " ++ expected ++ ", got " ++ got ++ " instead."
  | `Unexpected_end_of_input =>
    "Unexpected end of input."
  | `At_least_one_required =>
    "Expected at least one value."
  | ...
  };
```

Move `Levenshtein.find_closest_match` usage here. The Levenshtein module stays,
it just gets called at the rendering boundary instead of inside combinators.

### 5. Update PPX Error Boundary

In `packages/ppx/src/ppx.re` and `Css_file.re`, where errors are surfaced to
the user via `Location.raise_errorf`, call the rendering module to convert
structured errors to strings.

## Files to Change

| Layer | File | Change |
|-------|------|--------|
| Core types | `packages/css-grammar/lib/Rule.re` | Replace `type error = list(string)` with polyvariant |
| Core types | `packages/css-grammar/lib/Rule.rei` | Update interface |
| Combinators | `packages/css-grammar/lib/Combinators.re` | Delete 11 functions, simplify `xor`/`xor_with_expected` |
| Combinators | `packages/css-grammar/lib/Combinators.rei` | Update interface if needed |
| Value parsers | `packages/css-grammar/lib/Css_value_types.re` | Structured error construction |
| Modifiers | `packages/css-grammar/lib/Modifier.re` | Structured error construction |
| Error rendering | `packages/css-grammar/lib/Error_fmt.re` (new) | Rendering module |
| PPX | `packages/ppx/src/ppx.re` | Use Error_fmt at boundary |
| PPX extraction | `packages/ppx/src/Css_file.re` | Use Error_fmt at boundary |
| Tests | `packages/css-grammar/test/*.re` | Update error assertions |
| Snapshot tests | `packages/ppx/test/**/*.t` | Regenerate snapshots |

## Risks

- **Snapshot churn**: Many snapshot tests assert on exact error message text.
  Regenerate all after the refactor.
- **Generated code**: `packages/css-grammar/ppx/Generate.re` emits
  `Combinators.xor_with_expected` calls — verify the generated code still
  compiles with the new error type.
- **Levenshtein integration**: Currently baked into `create_error_message`.
  Must be preserved in the rendering module for "Did you mean?" suggestions.

## Verification

```bash
make test-css-grammar    # Grammar unit tests
make test-ppx-native     # PPX tests
make test-css-support    # Snapshot tests
make test-cx2-support    # CX2 snapshot tests
dune build               # Full build
```

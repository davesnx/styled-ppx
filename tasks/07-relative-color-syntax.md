# 07 — Relative Color Syntax

**Priority**: Medium  
**Effort**: Large  
**CSS Spec**: [CSS Color 5 — Relative colors](https://www.w3.org/TR/css-color-5/#relative-colors)

## Summary

Relative color syntax allows deriving new colors from existing ones by manipulating individual channels:

```css
color: rgb(from red r g b / 80%);           /* red at 80% opacity */
color: hsl(from var(--accent) h s 50%);     /* same hue/sat, forced lightness */
color: oklch(from blue l c calc(h + 30));   /* rotate hue by 30° */
```

This works with all color functions: `rgb()`, `hsl()`, `hwb()`, `lab()`, `lch()`, `oklab()`, `oklch()`, `color()`.

## Current State

None of the `function_rgb`, `function_hsl`, etc. types in `Parser.ml` have a `from <color>` variant. The grammar only accepts direct channel values.

## Files to Change

### 1. CSS Grammar — Extend Color Function Types
**File**: `packages/css-grammar/lib/Parser.ml`

Each color function type needs a relative variant. For example, `function_rgb` (lines 1124–1129):

```ocaml
and function_rgb =
  [ `Rgb_0 of extended_percentage list * (unit * alpha_value) option
  | `Rgb_1 of float list * (unit * alpha_value) option
  | `Rgb_2 of extended_percentage list * (unit * alpha_value) option
  | `Rgb_3 of float list * (unit * alpha_value) option
  | `Rgb_from of color * relative_color_channels  (* ADD: relative syntax *)
  ]
```

New shared type for relative channel values:
```ocaml
and relative_color_channel =
  [ `Channel_keyword of string     (* r, g, b, h, s, l, etc. *)
  | `Number of float
  | `Extended_percentage of extended_percentage
  | `Function_calc of calc_sum
  | `None_keyword                  (* 'none' keyword *)
  ]
```

Do this for all 8 color functions (`rgb`, `rgba`, `hsl`, `hsla`, `hwb`, `lab`, `lch`, `oklab`, `oklch`, `color`).

### 2. CSS Grammar — Spec Definitions
**File**: `packages/css-grammar/lib/Parser.ml`

Update the `[%spec_module]` definitions for each color function to include the `from` syntax. This is complex because the channel keywords are context-dependent:
- In `rgb()`: channels are `r`, `g`, `b`
- In `hsl()`: channels are `h`, `s`, `l`  
- In `oklch()`: channels are `l`, `c`, `h`

Each function's spec needs the `from <color>` prefix followed by channel expressions.

### 3. CSS Grammar — Channel Keyword Parsing
**File**: `packages/css-grammar/lib/Css_value_types.re`

Add a parser for relative color channel references. Channel keywords (`r`, `g`, `b`, `h`, `s`, `l`, `c`, `a`) need to be recognized as channel references in the right context (after `from`).

### 4. Runtime — Css_types
**File**: `packages/runtime/native/shared/Css_types.ml`

In the `Color` module, add `toString` for relative colors:
```ocaml
| `rgbFrom (origin, r, g, b, alpha) ->
  "rgb(from " ^ Color.toString origin ^ " " ^ ... ^ ")"
```

### 5. PPX — Property to Runtime
**File**: `packages/ppx/src/Property_to_runtime.re`

Extend `render_color` and related functions to handle relative color AST nodes. The runtime mapping needs to support the `from` keyword and channel references.

### 6. PPX — Property to String
**File**: `packages/ppx/src/Property_to_string.re`

Add string rendering for extraction.

## Tests to Add

### Grammar Validation
**File**: `packages/css-grammar/test/Parser_test.re`

```reason
test("rgb relative", () =>
  assert_valid_property("color", "rgb(from red r g b / 80%)"));
test("hsl relative", () =>
  assert_valid_property("color", "hsl(from blue h s 50%)"));
test("oklch relative hue rotation", () =>
  assert_valid_property("color", "oklch(from blue l c calc(h + 30))"));
test("relative with var origin", () =>
  assert_valid_property("color", "hsl(from var(--accent) h s l)"));
```

### PPX Snapshot
**Dir**: `packages/ppx/test/css-support/relative-colors.t/`

### Runtime
Test `toString` output for relative color values.

## Runtime Changes

Significant — each color function's type needs a new `from` variant in the runtime, plus `toString` logic. The channel keywords (`r`, `g`, `b`, etc.) are rendered as-is in the CSS output.

## Complexity Notes

This is the most complex feature in this list because:
1. It affects 8+ color function types
2. Channel keywords are context-dependent
3. Channel values can be `calc()` expressions referencing origin channels
4. The `none` keyword is valid for channels
5. Alpha channel uses the `/` separator

Consider a phased approach:
- **Phase 1**: `rgb(from <color> r g b)` with literal channel keywords (passthrough)
- **Phase 2**: `calc()` in channel positions
- **Phase 3**: All color functions

## Verification

```bash
make test-css-grammar    # Color function parsing
make test-css-support    # PPX output
make test-runtime        # String rendering
```

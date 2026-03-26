# 11 — `anchor()` and `anchor-size()` Functions

**Priority**: Medium  
**Effort**: Medium  
**CSS Spec**: [CSS Anchor Positioning](https://www.w3.org/TR/css-anchor-position-1/)

## Summary

The anchor positioning *properties* (`anchor-name`, `position-anchor`, `position-area`, etc.) are already defined in the grammar, but the *functions* used in property values are missing:

```css
.tooltip {
  position: fixed;
  position-anchor: --trigger;
  top: anchor(--trigger bottom);
  left: anchor(--trigger center);
  width: anchor-size(--trigger width);
  max-height: anchor-size(--trigger height, 300px);
}
```

### `anchor()` function
```
anchor( <anchor-element>? && <anchor-side>, <length-percentage>? )
```
- `<anchor-element>`: dashed-ident (`--name`) or implicit
- `<anchor-side>`: `top`, `right`, `bottom`, `left`, `start`, `end`, `self-start`, `self-end`, `center`, `<percentage>`
- Optional fallback value

### `anchor-size()` function
```
anchor-size( <anchor-element>? <anchor-size>, <length-percentage>? )
```
- `<anchor-size>`: `width`, `height`, `block`, `inline`, `self-block`, `self-inline`
- Optional fallback value

## Current State

- Properties defined: `anchor-name`, `anchor-scope`, `position-anchor`, `position-area`, `position-try`, `position-try-fallbacks`, `position-try-options`, `position-visibility`, `inset-area`
- Functions missing: `anchor()`, `anchor-size()`
- These functions are used inside property values like `top`, `left`, `width`, `height`, `inset`, `margin`, etc.

## Files to Change

### 1. CSS Grammar — Function Types
**File**: `packages/css-grammar/lib/Parser.ml`

Add type definitions:

```ocaml
and anchor_side =
  [ `Top | `Right | `Bottom | `Left
  | `Start | `End | `Self_start | `Self_end
  | `Center
  | `Extended_percentage of extended_percentage
  ]

and anchor_size_keyword =
  [ `Width | `Height
  | `Block | `Inline
  | `Self_block | `Self_inline
  ]

and function_anchor =
  string option            (* anchor element: --name *)
  * anchor_side            (* side *)
  * length_percentage option  (* fallback *)

and function_anchor_size =
  string option            (* anchor element: --name *)
  * anchor_size_keyword    (* size dimension *)
  * length_percentage option  (* fallback *)
```

### 2. CSS Grammar — Spec Module Definitions
**File**: `packages/css-grammar/lib/Parser.ml`

Add `[%spec_module]` definitions for both functions and register them:

```ocaml
module Function_anchor = [%spec_module
  "anchor( <dashed-ident>? && <anchor-side> , <length-percentage>? )"]

module Function_anchor_size = [%spec_module
  "anchor-size( <dashed-ident>? <anchor-size> , <length-percentage>? )"]
```

Register in the function registry:
```ocaml
Function "anchor()", pack_module (module Function_anchor);
Function "anchor-size()", pack_module (module Function_anchor_size);
```

### 3. CSS Grammar — Wire into Properties
**File**: `packages/css-grammar/lib/Parser.ml`

Properties that accept `<length>` or `<length-percentage>` should also accept `anchor()` and `anchor-size()`. The cleanest approach is to add them as alternatives in the extended types or in the property specs:

For inset properties (`top`, `right`, `bottom`, `left`, `inset-*`):
```ocaml
<extended-length> | <extended-percentage> | auto | anchor(<...>)
```

For sizing properties (`width`, `height`, `min-*`, `max-*`):
```ocaml
... | anchor-size(<...>)
```

### 4. Runtime — Css_types
**File**: `packages/runtime/native/shared/Css_types.ml`

Add `toString` for both functions:
```ocaml
module Anchor = struct
  let toString (element, side, fallback) =
    "anchor(" ^
    (match element with Some e -> e ^ " " | None -> "") ^
    anchor_side_to_string side ^
    (match fallback with Some f -> ", " ^ lp_to_string f | None -> "") ^
    ")"
end
```

### 5. PPX — Property to Runtime
**File**: `packages/ppx/src/Property_to_runtime.re`

Add rendering for `anchor()` and `anchor-size()` in the relevant property handlers (inset properties, sizing properties).

### 6. PPX — Property to String
**File**: `packages/ppx/src/Property_to_string.re`

Add string rendering.

## Tests to Add

### Grammar Validation
**File**: `packages/css-grammar/test/Parser_test.re`

```reason
test("anchor() basic", () =>
  assert_valid_property("top", "anchor(bottom)"));
test("anchor() with element", () =>
  assert_valid_property("top", "anchor(--trigger bottom)"));
test("anchor() with fallback", () =>
  assert_valid_property("left", "anchor(--trigger center, 50%)"));
test("anchor-size() basic", () =>
  assert_valid_property("width", "anchor-size(width)"));
test("anchor-size() with element", () =>
  assert_valid_property("width", "anchor-size(--trigger width)"));
test("anchor-size() with fallback", () =>
  assert_valid_property("max-height", "anchor-size(--trigger height, 300px)"));
```

### PPX Snapshot
**Dir**: `packages/ppx/test/css-support/anchor-positioning.t/`

```reason
let _ = [%css {|top: anchor(--trigger bottom)|}];
let _ = [%css {|width: anchor-size(--trigger width)|}];
let _ = [%css {|left: anchor(--trigger center, 50%)|}];
```

## Runtime Changes

Two new function types with `toString`. These are CSS function values, not new rule types, so they integrate into the existing length/percentage system.

## Verification

```bash
make test-css-grammar    # Function parsing
make test-css-support    # PPX output
make test-cx2-support    # Static extraction
make test-runtime        # String rendering
```

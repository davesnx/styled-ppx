# 10 — `linear()` Easing Function

**Priority**: Medium  
**Effort**: Small–Medium  
**CSS Spec**: [CSS Easing Functions 2 — `linear()`](https://www.w3.org/TR/css-easing-2/#the-linear-easing-function)

## Summary

The `linear()` function creates a piecewise-linear easing with explicit stops:

```css
transition-timing-function: linear(0, 0.25 75%, 1);
animation-timing-function: linear(0, 0.5 25% 75%, 1);
```

This enables complex easing curves that weren't possible with `cubic-bezier()` alone, commonly used for bounce effects and spring animations.

## Current State

The grammar has `Linear` as a keyword (the classic `linear` easing), plus `Cubic_bezier_timing_function` and `Step_timing_function`. The `linear()` function form with stop points is absent.

Relevant types in `Parser.ml`:
```ocaml
and timing_function =
  [ `Linear
  | `Cubic_bezier_timing_function of cubic_bezier_timing_function
  | `Step_timing_function of step_timing_function
  ]
```

## Files to Change

### 1. CSS Grammar — Add Linear Function Type
**File**: `packages/css-grammar/lib/Parser.ml`

Add:
```ocaml
and linear_stop = float * extended_percentage option * extended_percentage option

and linear_easing_function = linear_stop list
```

Extend `timing_function`:
```ocaml
and timing_function =
  [ `Linear
  | `Cubic_bezier_timing_function of cubic_bezier_timing_function
  | `Step_timing_function of step_timing_function
  | `Linear_easing_function of linear_easing_function    (* ADD *)
  ]
```

### 2. CSS Grammar — Spec Definition
**File**: `packages/css-grammar/lib/Parser.ml`

Add a `[%spec_module]` for the linear easing function. The syntax is:
```
linear( [ <number> && <percentage>{0,2} ]# )
```

Each stop is a number (output value) with 0–2 percentage input positions.

### 3. CSS Grammar — Update Properties Using Timing Function
The following properties accept `<timing-function>`:
- `transition-timing-function`
- `animation-timing-function`
- `animation` (shorthand)
- `transition` (shorthand)

Verify these property definitions reference the updated `timing_function` type.

### 4. Runtime — Css_types
**File**: `packages/runtime/native/shared/Css_types.ml`

In the `TimingFunction` module (find where `ease`, `linear`, `cubicBezier` etc. are defined), add:
```ocaml
| `linearFunction stops ->
  "linear(" ^
  String.concat ", " (List.map (fun (value, pos1, pos2) ->
    let v = Kloth.Float.to_string value in
    match pos1, pos2 with
    | None, None -> v
    | Some p1, None -> v ^ " " ^ Percentage.toString p1
    | Some p1, Some p2 -> v ^ " " ^ Percentage.toString p1 ^ " " ^ Percentage.toString p2
    | None, Some _ -> v  (* shouldn't happen *)
  ) stops) ^
  ")"
```

### 5. PPX — Property to Runtime
**File**: `packages/ppx/src/Property_to_runtime.re`

Find where `render_timing_function` is defined. Add a match arm for `Linear_easing_function`:
```reason
| `Linear_easing_function(stops) =>
  /* Map stops to runtime expression */
```

### 6. PPX — Property to String
**File**: `packages/ppx/src/Property_to_string.re`

Add string rendering.

## Tests to Add

### Grammar Validation
**File**: `packages/css-grammar/test/Parser_test.re`

```reason
test("linear() basic", () =>
  assert_valid_property("transition-timing-function", "linear(0, 1)"));
test("linear() with stops", () =>
  assert_valid_property("transition-timing-function", "linear(0, 0.25 75%, 1)"));
test("linear() with ranges", () =>
  assert_valid_property("animation-timing-function", "linear(0, 0.5 25% 75%, 1)"));
test("linear() single stop", () =>
  assert_valid_property("transition-timing-function", "linear(0.5)"));
```

### PPX Snapshot
**Dir**: `packages/ppx/test/css-support/easing-functions.t/` (or add to existing transitions test)

```reason
let _ = [%css {|transition-timing-function: linear(0, 0.25 75%, 1)|}];
let _ = [%css {|animation-timing-function: linear(0, 0.5 25% 75%, 1)|}];
```

## Runtime Changes

Add `linearFunction` variant to the timing function type in `Css_types.ml` plus `toString`.

## Verification

```bash
make test-css-grammar    # Easing function parsing
make test-css-support    # PPX output
make test-runtime        # String rendering
```

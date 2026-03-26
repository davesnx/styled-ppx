# 09 — CSS Math Functions (`abs`, `sign`, `round`, `mod`, trig)

**Priority**: Medium  
**Effort**: Large  
**CSS Spec**: [CSS Values 4 — Math Functions](https://www.w3.org/TR/css-values-4/#math)

## Summary

CSS defines a rich set of math functions beyond `calc()`/`min()`/`max()`/`clamp()`:

### Sign-related
```css
width: abs(20% - 100px);
flex-grow: sign(10% - 50px);
```

### Stepped value
```css
width: round(nearest, 100px, 50px);
width: mod(18px, 5px);
width: rem(18px, 5px);
```

### Trigonometric
```css
transform: rotate(atan2(1, 2));
width: calc(100px * sin(45deg));
height: calc(100px * cos(45deg));
transform: rotate(atan(0.5));
```

### Exponential
```css
font-size: calc(1rem * pow(1.5, 3));
width: calc(sqrt(2) * 100px);
```

## Current State

None of these exist in the grammar. The extended types only have `Function_calc`, `Function_min`, `Function_max`. The `calc_value` type doesn't include these functions as operands either.

## Files to Change

### 1. CSS Grammar — New Function Types
**File**: `packages/css-grammar/lib/Parser.ml`

Add type definitions for each function family:

```ocaml
(* Sign-related *)
and function_abs = calc_sum
and function_sign = calc_sum

(* Stepped value *)
and rounding_strategy = [ `Nearest | `Up | `Down | `To_zero ]
and function_round = rounding_strategy option * calc_sum * calc_sum
and function_mod = calc_sum * calc_sum
and function_rem = calc_sum * calc_sum

(* Trigonometric *)
and function_sin = calc_sum
and function_cos = calc_sum
and function_tan = calc_sum
and function_asin = calc_sum
and function_acos = calc_sum
and function_atan = calc_sum
and function_atan2 = calc_sum * calc_sum

(* Exponential *)
and function_pow = calc_sum * calc_sum
and function_sqrt = calc_sum
and function_exp = calc_sum
and function_log = calc_sum * calc_sum option
and function_hypot = calc_sum list
```

### 2. CSS Grammar — Extend `calc_value`
**File**: `packages/css-grammar/lib/Parser.ml`

The `calc_value` type (lines 126–133) needs to accept these functions as operands within `calc()`:

```ocaml
and calc_value =
  [ `Number of float
  | `Extended_length of extended_length
  | `Extended_percentage of extended_percentage
  | `Extended_angle of extended_angle
  | `Extended_time of extended_time
  | `Static of unit * calc_sum * unit
  (* ADD: *)
  | `Function_abs of calc_sum
  | `Function_sign of calc_sum
  | `Function_round of rounding_strategy option * calc_sum * calc_sum
  | `Function_mod of calc_sum * calc_sum
  | `Function_rem of calc_sum * calc_sum
  | `Function_sin of calc_sum
  | `Function_cos of calc_sum
  | `Function_tan of calc_sum
  | `Function_asin of calc_sum
  | `Function_acos of calc_sum
  | `Function_atan of calc_sum
  | `Function_atan2 of calc_sum * calc_sum
  | `Function_pow of calc_sum * calc_sum
  | `Function_sqrt of calc_sum
  | `Function_exp of calc_sum
  | `Function_log of calc_sum * calc_sum option
  | `Function_hypot of calc_sum list
  ]
```

### 3. CSS Grammar — Extend Extended Types
**File**: `packages/css-grammar/lib/Parser.ml`

Add all math functions to each extended type (like `extended_length`). Alternatively, these can be modeled as `calc_value` variants and only need to be in `calc_value` if they always live inside `calc()`.

However, per the CSS spec, these functions can appear anywhere a `<length>` is expected (not just inside `calc()`):
```css
width: abs(20% - 100px);  /* standalone, not inside calc() */
```

So they need to be in the extended types too.

### 4. CSS Grammar — Spec Module Parsers
**File**: `packages/css-grammar/lib/Css_value_types.re`

Add parsers for each function. They follow a pattern:
- `abs()`, `sign()`, `sin()`, `cos()`, `tan()`, `asin()`, `acos()`, `atan()`, `sqrt()`, `exp()`: single `calc_sum` argument
- `atan2()`, `pow()`, `mod()`, `rem()`: two comma-separated `calc_sum` arguments
- `round()`: optional rounding strategy + two `calc_sum` arguments
- `log()`: one required + one optional `calc_sum`
- `hypot()`: comma-separated list of `calc_sum`

### 5. Runtime — Css_types
**File**: `packages/runtime/native/shared/Css_types.ml`

Add `toString` for all math functions in the relevant modules (Length, Angle, etc.):
```ocaml
| `abs sum -> "abs(" ^ calc_sum_to_string sum ^ ")"
| `sin sum -> "sin(" ^ calc_sum_to_string sum ^ ")"
| `round (Some strategy, a, b) -> "round(" ^ strategy_str ^ ", " ^ ... ^ ")"
```

### 6. PPX — Property to Runtime
**File**: `packages/ppx/src/Property_to_runtime.re`

Add match arms in `render_extended_length` and similar for the new function variants.

### 7. PPX — Property to String
**File**: `packages/ppx/src/Property_to_string.re`

Add string rendering for extraction.

## Tests to Add

### Grammar Validation
**File**: `packages/css-grammar/test/Standard_test.re`

```reason
/* Sign functions */
test("abs", () => assert_valid_property("width", "abs(20% - 100px)"));
test("sign", () => assert_valid_property("flex-grow", "sign(100px - 50%)"));

/* Stepped */
test("round", () => assert_valid_property("width", "round(nearest, 100px, 50px)"));
test("mod", () => assert_valid_property("width", "mod(18px, 5px)"));
test("rem", () => assert_valid_property("width", "rem(18px, 5px)"));

/* Trig */
test("sin", () => assert_valid_property("width", "calc(100px * sin(45deg))"));
test("cos", () => assert_valid_property("width", "calc(100px * cos(45deg))"));
test("atan2", () => assert_valid_property("transform", "rotate(atan2(1, 2))"));

/* Exponential */
test("sqrt", () => assert_valid_property("width", "calc(sqrt(2) * 100px)"));
test("pow", () => assert_valid_property("font-size", "calc(1rem * pow(1.5, 3))"));
```

### PPX Snapshot
**Dir**: `packages/ppx/test/css-support/math-functions.t/`

## Runtime Changes

Extensive — every extended type's `toString` needs the new function cases. Consider implementing a shared `math_function_to_string` helper.

## Phased Approach

Given the scope, implement in phases:

1. **Phase 1**: `abs()`, `sign()` — simplest (single argument), most commonly used
2. **Phase 2**: `round()`, `mod()`, `rem()` — stepped values
3. **Phase 3**: Trigonometric functions — `sin()`, `cos()`, `tan()`, `asin()`, `acos()`, `atan()`, `atan2()`
4. **Phase 4**: Exponential functions — `pow()`, `sqrt()`, `exp()`, `log()`, `hypot()`

## Verification

```bash
make test-css-grammar    # Math function parsing
make test-css-support    # PPX output
make test-cx2-support    # Static extraction
make test-runtime        # String rendering
```

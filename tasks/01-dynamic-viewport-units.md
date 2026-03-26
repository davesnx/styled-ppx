# 01 — Dynamic Viewport Units (`dvh`/`svh`/`lvh` family)

**Priority**: High  
**Effort**: Small  
**CSS Spec**: [CSS Values Level 4 — Viewport-percentage lengths](https://www.w3.org/TR/css-values-4/#viewport-relative-lengths)

## Summary

Add the 12 missing dynamic/small/large viewport units:
- `dvh`, `dvw`, `dvmin`, `dvmax` (dynamic viewport)
- `svh`, `svw`, `svmin`, `svmax` (small viewport)
- `lvh`, `lvw`, `lvmin`, `lvmax` (large viewport)

These are widely supported in all modern browsers and commonly used for mobile-responsive layouts.

## Files to Change

### 1. CSS Grammar — Type Definitions
**File**: `packages/css-grammar/lib/Parser.ml` (lines 11–44, the `length` type)

Add 12 new variants after the existing viewport units (`Vb`, `Vi`):
```ocaml
| `Dvh of float
| `Dvw of float
| `Dvmin of float
| `Dvmax of float
| `Svh of float
| `Svw of float
| `Svmin of float
| `Svmax of float
| `Lvh of float
| `Lvw of float
| `Lvmin of float
| `Lvmax of float
```

### 2. CSS Grammar — Unit Parser
**File**: `packages/css-grammar/lib/Css_value_types.re`

Find where length dimension units are matched (the `length` parser). Add cases for the 12 new unit strings (`"dvh"`, `"dvw"`, etc.) mapping to their respective constructors.

### 3. Runtime — Length Type and toString
**File**: `packages/runtime/native/shared/Css_types.ml`

In the `Length` module:
- Add the 12 new constructors to `type t`
- Add `toString` cases: `` `dvh n -> Kloth.Float.to_string n ^ "dvh" `` etc.

### 4. PPX — Property to Runtime Mapping
**File**: `packages/ppx/src/Property_to_runtime.re`

Find `render_extended_length` or equivalent. Add match arms for the 12 new length variants, mapping them to the runtime `CSS.dvh(n)` etc. (or if the runtime uses a generic length approach, wire into that).

### 5. PPX — Property to String Mapping  
**File**: `packages/ppx/src/Property_to_string.re`

Add the new length variants to the string rendering for CSS extraction (`[%cx2]`).

## Tests to Add

### Grammar Validation
**File**: `packages/css-grammar/test/Standard_test.re`

Add test cases in the `<length>` test section:
```reason
test("dvh", () => assert_parse(length, "100dvh"));
test("svw", () => assert_parse(length, "50svw"));
test("lvmin", () => assert_parse(length, "10lvmin"));
/* ... all 12 units */
```

### PPX Snapshot
**Dir**: `packages/ppx/test/css-support/css-values.t/` (or new `viewport-units.t/`)

Add `input.re` with declarations using each unit:
```reason
let _ = [%css {|height: 100dvh|}];
let _ = [%css {|width: 50svw|}];
```

### CX2 Snapshot
**Dir**: `packages/ppx/test/cx2-support/` (matching directory)

Same pattern for extraction tests.

## Runtime Changes

Minimal — just type + `toString` additions. No new CSS module functions needed; these flow through the existing `Length` module.

## Verification

```bash
make test-css-grammar    # Grammar parsing works
make test-css-support    # PPX output correct
make test-cx2-support    # Static extraction correct
```

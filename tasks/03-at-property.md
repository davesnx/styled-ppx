# 03 — `@property` Custom Property Registration

**Priority**: High  
**Effort**: Medium  
**CSS Spec**: [CSS Properties and Values API Level 1](https://www.w3.org/TR/css-properties-values-api-1/)

## Summary

`@property` allows registering custom properties with type checking, initial values, and inheritance control:

```css
@property --my-color {
  syntax: "<color>";
  inherits: false;
  initial-value: red;
}
```

This is critical for custom property animations and type-safe CSS variables.

## Current State

- The stylesheet parser parses `@property` structurally via the generic `AT_RULE` production.
- PPX explicitly rejects it (`Css_to_runtime.re` line 109).
- The css-grammar layer already has `property_syntax`, `property_inherits`, and `property_initial_value` modules registered in the property registry (lines 14552–14556 of `Parser.ml`).

## Files to Change

### 1. PPX — Remove Rejection, Add Rendering
**File**: `packages/ppx/src/Css_to_runtime.re`

Remove `"property"` from the rejection switch-case. Add:

```reason
| "property" => render_at_property(~loc, at_rule)
```

Implement `render_at_property`:
- Extract the custom property name from the prelude (e.g., `--my-color`)
- Parse the block as declarations (it contains `syntax`, `inherits`, `initial-value`)
- Validate descriptor values using the existing grammar modules
- Emit `CSS.atProperty(~name="--my-color", ~syntax="<color>", ~inherits=false, ~initialValue="red")`

### 2. Runtime — CSS Module
**File**: `packages/runtime/native/CSS.ml`

Add:
```ocaml
let atProperty ~name ~syntax ~inherits ~initialValue =
  Rule.atProperty ~name ~syntax ~inherits ~initialValue
```

### 3. Runtime — Rule Type
**File**: `packages/runtime/native/Rule.ml`

Extend rule type:
```ocaml
type t =
  | ...
  | AtProperty of {
      name: string;
      syntax: string;
      inherits: bool;
      initial_value: string;
    }
```

Rendering:
```ocaml
| AtProperty { name; syntax; inherits; initial_value } ->
  "@property " ^ name ^ " { syntax: " ^ syntax ^ "; inherits: "
  ^ (if inherits then "true" else "false")
  ^ "; initial-value: " ^ initial_value ^ "; }"
```

### 4. Runtime — Melange Equivalent
**File**: `packages/runtime/melange/CSS.ml`

Mirror changes. For Emotion.js, `@property` must be injected globally (it's not scoped to a class).

### 5. Lexer Classification (Verify)
**File**: `packages/parser/lib/Lexer.re`

Verify that `@property` is classified as `AT_RULE` (since it has a block `{ ... }`). The custom property name `--my-color` in the prelude should lex as an `IDENT`.

## Tests to Add

### PPX Snapshot Tests
**Dir**: `packages/ppx/test/css-support/at-property.t/`

`input.re`:
```reason
let _ = [%css {|
  @property --my-color {
    syntax: "<color>";
    inherits: false;
    initial-value: red;
  }
|}];
```

### Grammar Validation Tests
**File**: `packages/css-grammar/test/Parser_test.re`

Test that `syntax`, `inherits`, and `initial-value` descriptors validate correctly:
```reason
test("syntax descriptor", () =>
  assert_valid_property("syntax", {|"<color>"|}));
test("inherits descriptor", () =>
  assert_valid_property("inherits", "false"));
test("initial-value descriptor", () =>
  assert_valid_property("initial-value", "red"));
```

### Runtime Tests
**File**: `packages/runtime/test/`

Test CSS string output for `@property` rules.

## Runtime Changes

Requires a new `Rule` variant. The `@property` rule is always global (not scoped to a selector), so:
- **Native SSR**: Emit as a top-level CSS block
- **Melange/Emotion**: Use `injectGlobal` or equivalent

## Verification

```bash
make test-css-grammar    # Descriptor validation
make test-css-support    # PPX output
make test-runtime        # String rendering
```

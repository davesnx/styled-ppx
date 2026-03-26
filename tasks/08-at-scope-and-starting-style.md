# 08 — `@scope` and `@starting-style`

**Priority**: Medium  
**Effort**: Medium  
**CSS Spec**: 
- [`@scope`](https://www.w3.org/TR/css-cascade-6/#scope-atrule)
- [`@starting-style`](https://www.w3.org/TR/css-transitions-2/#defining-before-change-style)

## Summary

### `@scope`
Scoped styles with explicit boundaries:
```css
@scope (.card) to (.card-body) {
  p { color: gray; }
}

@scope (.card) {
  :scope { border: 1px solid; }
  h2 { font-size: 1.2em; }
}
```

### `@starting-style`
Defines the style of an element before its first style update (for entry animations):
```css
@starting-style {
  .fade-in {
    opacity: 0;
    transform: translateY(20px);
  }
}

/* Or nested: */
.fade-in {
  opacity: 1;
  transition: opacity 0.5s;
  
  @starting-style {
    opacity: 0;
  }
}
```

## Current State

Both are parsed structurally via the generic `AT_RULE` production but rejected by the PPX.

## Files to Change

### 1. PPX — Remove Rejections
**File**: `packages/ppx/src/Css_to_runtime.re`

Remove `"scope"` (line 112) and `"starting-style"` (line 113) from the rejection switch.

### 2. PPX — Add `@scope` Handler
**File**: `packages/ppx/src/Css_to_runtime.re`

```reason
| "scope" => render_scope(~loc, at_rule)
```

`render_scope`:
- Parse the prelude: `(.card) to (.card-body)` — this contains selector expressions
- The prelude has two parts: scope root (required) and scope limit (optional, after `to`)
- Render as `CSS.scope(~root=".card", ~limit=".card-body", [rules])`
- For simplicity, pass the prelude through as a raw string (like `@media`)

### 3. PPX — Add `@starting-style` Handler
**File**: `packages/ppx/src/Css_to_runtime.re`

```reason
| "starting-style" => render_starting_style(~loc, at_rule)
```

`render_starting_style`:
- Has no prelude (just a block)
- Render as `CSS.startingStyle([rules])`
- The block is a list of declarations/rules, processed recursively

### 4. Runtime — Rule Type
**File**: `packages/runtime/native/Rule.ml`

```ocaml
type t =
  | ...
  | Scope of string * t list              (* @scope (root) to (limit) { rules } *)
  | StartingStyle of t list               (* @starting-style { rules } *)
```

Rendering:
```ocaml
| Scope (prelude, rules) ->
  "@scope " ^ prelude ^ " {" ^ render_rules rules ^ "}"
| StartingStyle rules ->
  "@starting-style {" ^ render_rules rules ^ "}"
```

### 5. Runtime — CSS Module
**File**: `packages/runtime/native/CSS.ml`

```ocaml
let scope prelude rules = Rule.scope prelude rules
let startingStyle rules = Rule.startingStyle rules
```

### 6. Runtime — Melange Equivalent
**File**: `packages/runtime/melange/CSS.ml`

Mirror changes. Both `@scope` and `@starting-style` can nest inside style rules.

## Tests to Add

### PPX Snapshot Tests
**Dir**: `packages/ppx/test/css-support/scope.t/`

```reason
let _ = [%css {|
  @scope (.card) to (.card-body) {
    color: gray;
  }
|}];

let _ = [%css {|
  @scope (.card) {
    color: red;
  }
|}];
```

**Dir**: `packages/ppx/test/css-support/starting-style.t/`

```reason
let _ = [%css {|
  @starting-style {
    opacity: 0;
  }
|}];
```

### PPX Native Tests
**File**: `packages/ppx/test/native/At_rules_test.re`

### Runtime Tests
Test CSS string output for both at-rules.

## Runtime Changes

Two new `Rule` variants. Both follow the same nesting pattern as `@media` and `@container`.

`@starting-style` is simple (no prelude, just a block). `@scope` has a prelude with selector syntax but can be passed through as a string for the initial implementation.

## Verification

```bash
make test-ppx-native     # At-rule handling
make test-css-support    # PPX output
make test-runtime        # String rendering
```

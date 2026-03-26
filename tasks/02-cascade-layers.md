# 02 — Cascade Layers (`@layer`)

**Priority**: High  
**Effort**: Medium  
**CSS Spec**: [CSS Cascade 5 — Cascade Layers](https://www.w3.org/TR/css-cascade-5/#layering)

## Summary

`@layer` is a cornerstone of modern CSS architecture. It controls cascade priority without relying on specificity hacks. Three syntaxes need support:

```css
@layer utilities;                       /* declaration (statement) */
@layer base, utilities;                 /* ordering (statement) */
@layer utilities { .btn { color: red } } /* block with rules */
```

## Current State

- The stylesheet parser (`Parser.mly`) already parses `@layer` structurally via the generic `AT_RULE` production (block form) or `AT_RULE_STATEMENT` (statement form).
- The PPX (`Css_to_runtime.re` line 111) explicitly rejects it: `"At-rule @layer is not supported in styled-ppx"`.
- No grammar-level AST types exist for `@layer`.

## Files to Change

### 1. Lexer — At-Rule Classification
**File**: `packages/parser/lib/Lexer.re`

Currently `@layer` falls into `AT_RULE` or `AT_RULE_STATEMENT`. Verify that the lexer correctly classifies both forms:
- `@layer name { ... }` → `AT_RULE` (has a block)
- `@layer name;` → `AT_RULE_STATEMENT` (statement)

The generic productions should already handle this, but verify.

### 2. PPX — Remove Rejection, Add Rendering
**File**: `packages/ppx/src/Css_to_runtime.re`

Remove `"layer"` from the rejection switch-case (lines 111). Add a new handler:

```reason
| "layer" => render_layer(~loc, at_rule)
```

Implement `render_layer`:
- **Statement form** (`@layer base, utilities;`): emit `CSS.layer("base, utilities")`
- **Block form** (`@layer utilities { ... }`): emit `CSS.layerBlock("utilities", [rules])`

The prelude (layer name) can be passed through as a string (similar to how `@media` works). The block content recurses through `render_declarations`.

### 3. Runtime — CSS Module
**File**: `packages/runtime/native/CSS.ml`

Add new functions:
```ocaml
(* @layer name; — declaration/ordering form *)
let layer names = Rule.layer names

(* @layer name { rules } — block form *)
let layerBlock name rules = Rule.layerBlock name rules
```

### 4. Runtime — Rule Type
**File**: `packages/runtime/native/Rule.ml`

Extend the rule type to support `@layer`:
```ocaml
type t =
  | ...
  | Layer of string                    (* @layer name; *)
  | LayerBlock of string * t list      (* @layer name { ... } *)
```

Add rendering in the `toString` / render function:
```ocaml
| Layer names -> "@layer " ^ names ^ ";"
| LayerBlock (name, rules) -> "@layer " ^ name ^ " {" ^ render_rules rules ^ "}"
```

### 5. Runtime — Melange Equivalent
**File**: `packages/runtime/melange/CSS.ml`

Mirror the native runtime additions. The melange runtime emits to Emotion.js, which may need a `css.global` or `injectGlobal` approach for `@layer`.

### 6. CSS Grammar (Optional Enhancement)
**File**: `packages/css-grammar/lib/Parser.ml`

Optionally add a `layer_prelude` type to validate the layer name:
```ocaml
and layer_prelude =
  [ `Layer_name of string
  | `Layer_names of string list  (* ordering form *)
  ]
```

This is lower priority since the prelude can be passed through as a raw string.

## Tests to Add

### PPX Snapshot Tests
**Dir**: `packages/ppx/test/css-support/layer.t/`

`input.re`:
```reason
let _ = [%css {|
  @layer utilities;
|}];

let _ = [%css {|
  @layer base, utilities;
|}];

let _ = [%css {|
  @layer utilities {
    color: red;
  }
|}];
```

### PPX Native Tests
**File**: `packages/ppx/test/native/At_rules_test.re`

Add test cases for `@layer` statement and block forms.

### Runtime Tests
**File**: `packages/runtime/test/`

Test that `CSS.layer` and `CSS.layerBlock` produce correct CSS strings.

## Runtime Changes

This requires new `Rule` variants in both native and melange runtimes. The main complexity is ensuring `@layer` renders correctly:
- In native SSR: direct CSS string output
- In melange/Emotion: may need `injectGlobal` or similar since `@layer` is a top-level construct

## Verification

```bash
make test-ppx-native     # At-rule handling
make test-css-support    # PPX output snapshots
make test-runtime        # CSS string rendering
```

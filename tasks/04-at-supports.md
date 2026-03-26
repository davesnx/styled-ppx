# 04 — `@supports` Feature Queries

**Priority**: High  
**Effort**: Medium  
**CSS Spec**: [CSS Conditional Rules 3 — `@supports`](https://www.w3.org/TR/css-conditional-3/#at-supports)

## Summary

`@supports` enables progressive enhancement by conditionally applying styles:

```css
@supports (display: grid) {
  .container { display: grid; }
}

@supports not (display: grid) {
  .container { display: flex; }
}

@supports (display: grid) and (gap: 1rem) {
  .container { gap: 1rem; }
}
```

## Current State

- The stylesheet parser handles `@supports` structurally via the generic `AT_RULE` production (prelude + brace block containing a stylesheet).
- PPX rejects it (`Css_to_runtime.re` line 98).
- The css-grammar layer already has full `supports_condition` types defined:
  - `supports_condition`, `supports_feature`, `supports_decl`, `supports_selector_fn` (lines 5721–5739 of `Parser.ml`)
  - These are registered in the registry but not wired into PPX rendering.

## Files to Change

### 1. PPX — Remove Rejection, Add Rendering
**File**: `packages/ppx/src/Css_to_runtime.re`

Remove `"supports"` from the rejection switch-case. Add:

```reason
| "supports" => render_supports_query(~loc, at_rule)
```

Implement `render_supports_query` — follow the same pattern as `render_media_query`:
- Parse the prelude using `Css_grammar.Parser.supports_condition`
- Pass it through as a string condition
- Recursively render the block declarations
- Emit `CSS.supports(condition_string, [rules])`

### 2. CSS Grammar — Validate Prelude
**File**: `packages/css-grammar/lib/Parser.ml`

Expose a parser for the `@supports` prelude. There's likely already a `supports_condition` rule registered — verify it's accessible via `parse_at_rule_prelude` (similar to how `media_query_list` is used).

### 3. Runtime — CSS Module
**File**: `packages/runtime/native/CSS.ml`

Add:
```ocaml
let supports condition rules = Rule.supports condition rules
```

### 4. Runtime — Rule Type
**File**: `packages/runtime/native/Rule.ml`

Extend rule type:
```ocaml
type t =
  | ...
  | Supports of string * t list   (* @supports (condition) { rules } *)
```

Rendering:
```ocaml
| Supports (condition, rules) ->
  "@supports " ^ condition ^ " {" ^ render_rules rules ^ "}"
```

### 5. Runtime — Melange Equivalent
**File**: `packages/runtime/melange/CSS.ml`

Mirror. Emotion.js supports `@supports` natively inside style objects.

## Tests to Add

### PPX Snapshot Tests
**Dir**: `packages/ppx/test/css-support/supports.t/`

`input.re`:
```reason
let _ = [%css {|
  @supports (display: grid) {
    display: grid;
  }
|}];

let _ = [%css {|
  @supports not (display: flex) {
    display: block;
  }
|}];

let _ = [%css {|
  @supports (display: grid) and (gap: 1rem) {
    gap: 1rem;
  }
|}];

let _ = [%css {|
  @supports selector(:has(> .a)) {
    color: red;
  }
|}];
```

### PPX Native Tests
**File**: `packages/ppx/test/native/At_rules_test.re`

Test `@supports` with various condition types: declaration, negation, conjunction, disjunction, `selector()`.

### Runtime Tests
Test CSS string output.

## Runtime Changes

New `Supports` rule variant in both runtimes. `@supports` nests like `@media`, so the rendering logic is structurally identical.

## Verification

```bash
make test-css-grammar    # Supports condition validation
make test-ppx-native     # At-rule handling
make test-css-support    # PPX output snapshots
make test-runtime        # CSS string rendering
```

# 12 — Attribute Selector Case-Sensitivity Modifiers (`i`/`s`)

**Priority**: Medium  
**Effort**: Small  
**CSS Spec**: [Selectors 4 — Attribute selectors](https://www.w3.org/TR/selectors-4/#attribute-case)

## Summary

CSS attribute selectors support case-sensitivity flags:

```css
[href$=".pdf" i] { }   /* case-insensitive match */
[type="submit" s] { }  /* case-sensitive match (explicit) */
```

The `i` flag is commonly used for matching attributes like `href` or `class` case-insensitively.

## Current State

- `Parser.mly` (line 368) has a TODO: `/* TODO: add attr-modifier */`
- The `attribute_selector` production handles `[attr]`, `[attr=val]`, `[attr~=val]`, etc. but stops before the modifier
- The CSS grammar's `attribute_selector` type (line 425–434 of `Parser.ml`) already defines `attr_modifier = [ \`I | \`S ]` — it's in the type system but not parsed
- The AST (`Ast.re`) represents attribute selectors with `Attr_value` and `To_equal` variants, neither of which carries a modifier

## Files to Change

### 1. Parser — Add Modifier to Attribute Selector
**File**: `packages/parser/lib/Parser.mly`

Extend the `attribute_selector` production to accept an optional `i` or `s` after the value:

```
/* [ wq-name = "value" i] */
| LEFT_BRACKET
    i = wq_name
    m = attr_matcher
    v = STRING
    modifier = attr_modifier?
    RIGHT_BRACKET {
    Attribute(
      To_equal({
        name = i;
        kind = m;
        value = Attr_string v;
        modifier = modifier;  (* NEW *)
      })
    )
  }
```

Add a new production:
```
attr_modifier:
  | i = IDENT {
    match String.lowercase_ascii i with
    | "i" -> Some Case_insensitive
    | "s" -> Some Case_sensitive
    | _ -> raise (Failure "Invalid attribute modifier")
  }
```

### 2. AST — Add Modifier to Types
**File**: `packages/parser/lib/Ast.re`

Add a modifier type and extend the attribute selector representation:

```reason
type attr_modifier =
  | Case_insensitive   /* i */
  | Case_sensitive;    /* s */

type attribute_value = {
  name: string,
  kind: attr_matcher,
  value: attr_value,
  modifier: option(attr_modifier),  /* NEW */
};
```

### 3. Parser Render — Output Modifier
**File**: `packages/parser/lib/` (find the render/printer for AST)

When printing back the attribute selector, include the modifier:
```reason
| To_equal({modifier: Some(Case_insensitive), ...}) => ... ^ " i]"
| To_equal({modifier: Some(Case_sensitive), ...}) => ... ^ " s]"
| To_equal({modifier: None, ...}) => ... ^ "]"
```

### 4. PPX — Selector Rendering
**File**: `packages/ppx/src/Css_to_runtime.re` (or wherever selectors are rendered)

Ensure the modifier is included when rendering attribute selectors to CSS strings.

## Tests to Add

### Parser Tests
**File**: `packages/parser/test/Parser_test.re`

```reason
test("[attr=val i] case-insensitive", () =>
  assert_parses("[href$=\".pdf\" i] { }"));
test("[attr=val s] case-sensitive", () =>
  assert_parses("[type=\"submit\" s] { }"));
```

### PPX Snapshot Tests
**Dir**: `packages/ppx/test/css-support/selectors-attribute.t/` (or add to existing)

```reason
let _ = [%css {|
  & [href$=".pdf" i] {
    color: red;
  }
|}];
```

### PPX Native Tests
**File**: `packages/ppx/test/native/Selectors_test.re`

## Runtime Changes

None — attribute selectors are rendered as CSS strings. The modifier is just appended to the string output.

## Verification

```bash
make test-parser         # Attribute selector parsing
make test-ppx-native     # Selector rendering
make test-css-support    # PPX output
```

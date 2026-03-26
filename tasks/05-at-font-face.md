# 05 — `@font-face` Font Declarations

**Priority**: High  
**Effort**: Medium  
**CSS Spec**: [CSS Fonts 4 — `@font-face`](https://www.w3.org/TR/css-fonts-4/#font-face-rule)

## Summary

`@font-face` is fundamental for web typography:

```css
@font-face {
  font-family: "MyFont";
  src: url("font.woff2") format("woff2"),
       url("font.woff") format("woff");
  font-weight: 400 700;
  font-style: normal;
  font-display: swap;
  unicode-range: U+0000-00FF;
}
```

## Current State

- Parsed structurally via the generic `AT_RULE` production (no prelude, just a block).
- PPX rejects it (`Css_to_runtime.re` line 100).
- The css-grammar layer has property definitions for all `@font-face` descriptors: `font-family`, `src`, `font-weight`, `font-style`, `font-stretch`, `font-display`, `unicode-range`, `font-feature-settings`, `font-variation-settings`.

## Files to Change

### 1. PPX — Remove Rejection, Add Rendering
**File**: `packages/ppx/src/Css_to_runtime.re`

Remove `"font-face"` from the rejection switch. Add:

```reason
| "font-face" => render_font_face(~loc, at_rule)
```

Implement `render_font_face`:
- `@font-face` has no prelude (just a block of descriptors)
- Parse the block as a list of declarations
- Map each descriptor to its runtime equivalent
- Emit `CSS.fontFace(~fontFamily="MyFont", ~src=[...], ~fontWeight=..., ())`

The descriptors are a fixed set — unlike regular properties, they map to `@font-face` descriptor names. Some descriptors (`src`) have unique value syntax.

### 2. Runtime — CSS Module
**File**: `packages/runtime/native/CSS.ml`

Add:
```ocaml
let fontFace
  ~fontFamily
  ~src
  ?fontStyle
  ?fontWeight
  ?fontStretch
  ?fontDisplay
  ?unicodeRange
  () = Rule.fontFace ~fontFamily ~src ...
```

Or simpler: accept a list of declarations:
```ocaml
let fontFace declarations = Rule.fontFace declarations
```

### 3. Runtime — Rule Type
**File**: `packages/runtime/native/Rule.ml`

Extend rule type:
```ocaml
type t =
  | ...
  | FontFace of (string * string) list   (* descriptor name-value pairs *)
```

Rendering:
```ocaml
| FontFace descriptors ->
  "@font-face {" ^
  String.concat "; " (List.map (fun (k, v) -> k ^ ": " ^ v) descriptors) ^
  "}"
```

### 4. Runtime — Melange Equivalent
**File**: `packages/runtime/melange/CSS.ml`

Emotion.js has `fontFace()` support. Map to the appropriate bindings.

### 5. PPX — Descriptor Validation
**File**: `packages/ppx/src/Property_to_runtime.re` (or a new `Descriptor_to_runtime.re`)

The descriptors inside `@font-face` need different handling than regular properties. Some descriptors overlap with properties (`font-family`, `font-weight`) but have different value spaces. In particular:
- `src` accepts `url() format()` and `local()` which aren't regular property values
- `font-weight` accepts ranges like `400 700`

Consider either:
- Reusing existing property parsers where they match
- Adding descriptor-specific parsers for `src` and range values

## Tests to Add

### PPX Snapshot Tests
**Dir**: `packages/ppx/test/css-support/font-face.t/`

`input.re`:
```reason
let _ = [%css {|
  @font-face {
    font-family: "CustomFont";
    src: url("font.woff2") format("woff2");
    font-weight: 400;
    font-display: swap;
  }
|}];
```

### PPX Native Tests
**File**: `packages/ppx/test/native/At_rules_test.re`

### Runtime Tests
Test CSS string output of `@font-face` blocks.

## Runtime Changes

New `FontFace` rule variant. `@font-face` is always global (never scoped), so:
- **Native SSR**: Emit as top-level CSS block
- **Melange/Emotion**: Use Emotion's `fontFace` or `injectGlobal`

## Complexity Notes

The `src` descriptor is the most complex part. Its value syntax includes:
```
src: url("f.woff2") format("woff2"),
     local("Font Name"),
     url("f.woff") format("woff") tech(color-COLRv1);
```

Consider starting with basic `url()` + `format()` support and adding `local()` + `tech()` later.

## Verification

```bash
make test-css-grammar    # Descriptor validation
make test-ppx-native     # At-rule rendering
make test-css-support    # PPX output snapshots
make test-runtime        # CSS string rendering
```

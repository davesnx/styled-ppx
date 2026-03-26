# CSS Spec Gap — Implementation Plans

Plans for missing CSS features in styled-ppx, ordered by priority.

## High Impact

| # | Feature | Effort | Key Files |
|---|---------|--------|-----------|
| [01](./01-dynamic-viewport-units.md) | Dynamic viewport units (`dvh`/`svh`/`lvh`) | Small | `Parser.ml`, `Css_value_types.re`, `Css_types.ml` |
| [02](./02-cascade-layers.md) | `@layer` cascade layers | Medium | `Css_to_runtime.re`, `Rule.ml`, `CSS.ml` |
| [03](./03-at-property.md) | `@property` custom property registration | Medium | `Css_to_runtime.re`, `Rule.ml`, `CSS.ml` |
| [04](./04-at-supports.md) | `@supports` feature queries | Medium | `Css_to_runtime.re`, `Rule.ml`, `CSS.ml` |
| [05](./05-at-font-face.md) | `@font-face` font declarations | Medium | `Css_to_runtime.re`, `Rule.ml`, `CSS.ml` |
| [06](./06-clamp-in-extended-types.md) | Wire `clamp()` into extended types | Small | `Parser.ml`, `Css_value_types.re`, `Css_types.ml` |

## Architecture & Correctness

| # | Feature | Effort | Key Files |
|---|---------|--------|-----------|
| [13](./13-polyvariant-error-handling.md) | Polyvariant error handling in combinators | Large | `Combinators.re`, `Rule.re`, `Css_value_types.re`, `ppx.re` |
| [14](./14-animation-box-shadow-correctness.md) | Animation & box-shadow spec correctness | Medium | `Property_to_runtime.re`, `Parser.ml`, `Css_types.ml` |
| [15](./15-css-grammar-audit.md) | CSS Grammar audit — Generate.re & Parser.ml | Done | `Generate.re`, `Parser.ml` |
| [16](./16-css-number-token-metadata.md) | CSS number token metadata / `<integer>` correctness | Medium | `Tokens.re`, `Lexer.re`, `Parser.mly`, `Css_value_types.re` |

## Medium Impact

| # | Feature | Effort | Key Files |
|---|---------|--------|-----------|
| [07](./07-relative-color-syntax.md) | Relative color syntax (`from`) | Large | `Parser.ml`, `Css_value_types.re`, `Css_types.ml` |
| [08](./08-at-scope-and-starting-style.md) | `@scope` and `@starting-style` | Medium | `Css_to_runtime.re`, `Rule.ml`, `CSS.ml` |
| [09](./09-css-math-functions.md) | Math functions (`abs`, `sin`, `round`, etc.) | Large | `Parser.ml`, `Css_value_types.re`, `Css_types.ml` |
| [10](./10-linear-easing-function.md) | `linear()` easing function | Small–Med | `Parser.ml`, `Css_types.ml`, `Property_to_runtime.re` |
| [11](./11-anchor-functions.md) | `anchor()` and `anchor-size()` functions | Medium | `Parser.ml`, `Css_types.ml`, `Property_to_runtime.re` |
| [12](./12-attribute-selector-modifiers.md) | Attribute selector `i`/`s` modifiers | Small | `Parser.mly`, `Ast.re` |

## Common File Reference

Each feature touches a subset of these files:

| Layer | File | Role |
|-------|------|------|
| **Grammar types** | `packages/css-grammar/lib/Parser.ml` | AST type definitions, `[%spec_module]` property defs, registry |
| **Grammar parsers** | `packages/css-grammar/lib/Css_value_types.re` | Primitive value parsers (`<length>`, `<color>`, etc.) |
| **Stylesheet parser** | `packages/parser/lib/Parser.mly` | Menhir grammar for CSS syntax |
| **Stylesheet AST** | `packages/parser/lib/Ast.re` | AST node types |
| **Stylesheet lexer** | `packages/parser/lib/Lexer.re` | Token definitions |
| **PPX at-rules** | `packages/ppx/src/Css_to_runtime.re` | At-rule dispatch and rendering |
| **PPX properties** | `packages/ppx/src/Property_to_runtime.re` | Property value → OCaml expression |
| **PPX extraction** | `packages/ppx/src/Property_to_string.re` | Property value → CSS string (cx2) |
| **Runtime types** | `packages/runtime/native/shared/Css_types.ml` | Runtime types with `toString` |
| **Runtime rules** | `packages/runtime/native/Rule.ml` | Rule rendering (`@media`, `@layer`, etc.) |
| **Runtime API** | `packages/runtime/native/CSS.ml` | Public CSS module API |
| **Runtime (melange)** | `packages/runtime/melange/CSS.ml` | Melange/Emotion runtime |

## Test Targets

```bash
make test-css-grammar          # Grammar validation tests
make test-parser               # Lexer + parser tests
make test-ppx-native           # PPX at-rule/selector tests
make test-css-support          # PPX cram snapshots
make test-cx2-support          # CX2 extraction cram snapshots
make test-runtime              # Runtime string rendering
```

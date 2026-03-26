# CSS Number Tokens — Spec Fidelity Audit

Follow-up task for CSS number lexing/tokenization after confirming that the immediate lexer shape is mostly fine, but token metadata does not fully match CSS Syntax Level 3.

## Goal

Audit and, if worthwhile, implement spec-faithful numeric token metadata without destabilizing the parser work currently in flight.

## Findings So Far

- `packages/parser/lib/Lexer.re` already accepts the important CSS number forms: integers, decimals, leading-dot decimals, and exponents.
- `float_of_string` / `Float.of_string` is not the main problem for accepted CSS number spellings.
- The real gap is that CSS number tokens carry an `integer` vs `number` type flag, and we currently drop that distinction.
- Because we only keep floats, `<integer>` in `packages/css-grammar/lib/Css_value_types.re` currently uses `Float.is_integer`, which makes forms like `1.0` and `1e2` behave as integers even though CSS tokenization treats them as non-integer number tokens.

## Spec Cases To Lock Down

- `.5` should lex as a number
- `5.` should lex as `NUMBER(5)` then `DOT`
- `1e2` should lex as a number
- `1e-2` should lex as a number
- `1efoo` should lex as a dimension, not a number
- `1.0` should not count as an `<integer>` token
- `01` should still count as an integer-form number token

## Proposed Work

1. Add focused tests first in `packages/parser/test/Lexer_test.re` and `packages/css-grammar/test/Standard_test.re` for the cases above.
2. Decide whether to preserve only numeric kind (`integer` vs `number`) or also original representation/sign.
3. If implementing metadata, thread it through:
   - `packages/parser/lib/Tokens.re`
   - `packages/parser/lib/Lexer.re`
   - `packages/parser/lib/Parser.mly`
   - `packages/css-grammar/lib/Css_value_types.re`
4. Re-check any selector/nth parsing paths that currently assume raw floats from `NUMBER` / `DIMENSION`.
5. Run parser and grammar tests plus any affected expect/cram tests.

## Key Files

- `packages/parser/lib/Tokens.re`
- `packages/parser/lib/Lexer.re`
- `packages/parser/lib/Parser.mly`
- `packages/css-grammar/lib/Css_value_types.re`
- `packages/parser/test/Lexer_test.re`
- `packages/css-grammar/test/Standard_test.re`

## Validation

```bash
make test-parser
make test-css-grammar
```

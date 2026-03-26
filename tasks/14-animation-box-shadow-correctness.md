# 14 — CSS Spec Correctness: Animations & Box Shadows

**Priority**: Medium  
**Effort**: Medium  
**CSS Specs**:
- [CSS Animations Level 1](https://www.w3.org/TR/css-animations-1/)
- [CSS Backgrounds Level 3 — box-shadow](https://www.w3.org/TR/css-backgrounds-3/#box-shadow)

## Summary

Audit found correctness gaps in animation and box-shadow handling. Most
functionality works but there are spec deviations, naming bugs, missing
test coverage, and stale commented-out tests.

---

## A. Animations

### A1. Swapped Variable Names in `render_single_animation_no_interp`

**File**: `packages/ppx/src/Property_to_runtime.re:4031–4043`

The `single_animation_no_interp` type (`Parser.ml:5558–5566`) has tuple positions:
- Position 1: first `<extended-time>` = **duration** (per CSS spec)
- Position 3: second `<extended-time>` = **delay** (per CSS spec)

But the destructuring names them backwards:

```reason
(
  name,            /* position 0: correct */
  delay,           /* position 1: WRONG — this is duration */
  timingFunction,  /* position 2: correct */
  duration,        /* position 3: WRONG — this is delay */
  ...
)
```

Then the labeled argument usage ALSO swaps them:

```reason
~duration=?[%e render_option(~loc, ..., duration)],  /* duration var = position 3 (delay) */
~delay=?[%e render_option(~loc, ..., delay)],        /* delay var = position 1 (duration) */
```

**Impact**: The two swaps may cancel out (producing correct output), or they
may produce wrong output depending on how `match_longest` assigns positions
with the `||` combinator. The existing tests pass, but the naming is confusing
and fragile. Needs investigation and fix regardless.

**Fix**: Rename the destructured variables to match their actual meaning:

```reason
(name, duration, timingFunction, delay, iterationCount, direction, fillMode, playState)
```

Then verify the labeled argument assignments are correct:

```reason
~duration=?[%e render_option(~loc, ..., duration)],
~delay=?[%e render_option(~loc, ..., delay)],
```

**Verification**: Run animation tests, check that `animation: foo 1s 2s`
produces `duration=1s, delay=2s` (not the reverse).

### A2. Newer Animation Properties Lack Runtime Codegen

These properties are validated by the CSS grammar but have no entry in
`Property_to_runtime.re`, so they fall back to `render_when_unsupported_features`
(unsafe string rendering) in the `[%css]` path:

- `animation-composition`
- `animation-timeline`
- `animation-range`
- `animation-range-start`
- `animation-range-end`

**Fix**: Add `polymorphic` handlers in `Property_to_runtime.re` for each, or
at minimum document them as intentionally unsupported with a TODO.

**Priority**: Low — these are CSS Animations Level 2 properties with limited
browser support. The cx2 path handles them correctly (raw CSS extraction).

### A3. Commented-Out animation-name Interpolation Tests

**File**: `packages/ppx/test/cx2-support/all-interpolations.t/input.re:38–39`

```reason
/* Interpolated - Note: keyframe interpolation with animation-name has type constraints */
/* [%cx2 {|animation-name: $(foo)|}]; */
/* [%cx2 {|animation-name: $(foo), $(bar)|}]; */
```

**Action**: Investigate the type constraint issue. If it's resolved, uncomment.
If it's a known limitation, add a tracking comment with more detail.

### A4. Missing Shorthand + Interpolation Test for cx2

No test exercises `[%cx2 {|animation: $(name) 1s ease-in|}]`. This is a
valid use case where the animation name is interpolated within the shorthand.

**Action**: Add test case in `packages/ppx/test/cx2-support/animations.t/`.

---

## B. Box Shadows

### B1. `inset` Keyword Positioning (Spec Deviation)

**CSS Spec** (Backgrounds Level 3):

```
<shadow> = inset? && <length>{2,4} && <color>?
```

The `&&` combinator means **any order** is valid. Both of these should parse:
- `inset 1px 2px 3px black` (inset first)
- `1px 2px 3px black inset` (inset last)

**Current grammar** (`Parser.ml:13122–13125`):

```
"[ 'inset' ]? [ <extended-length> | <interpolation> ]{2,4} [ <color> | <interpolation> ]?"
```

This uses **sequential ordering** — `inset` is only accepted before lengths.
The trailing-inset form is rejected.

**Additional irony**: The runtime `Shadow.box` (`Css_types.ml:3699`) emits
`inset` **at the end** (`^ if inset then " inset" else ""`), so the parser
rejects what the runtime produces.

**Fix**: Change the grammar to use `&&` (any-order) for `inset`, or add an
alternative branch:

```
"[ 'inset' ]? [ <extended-length> | <interpolation> ]{2,4} [ <color> | <interpolation> ]? [ 'inset' ]?"
```

With a constraint that at most one `inset` is present. Alternatively, since
`inset` before lengths is the dominant convention and the trailing form is
rare, this could be documented as an intentional simplification.

### B2. Commented-Out `[%css]` Tests That Should Work

**File**: `packages/ppx/test/css-support/backgrounds-and-borders-module.t/input.re:172–175`

```reason
/* The following shadow declarations are not supported in the CSS Parser */
/* [%css {|box-shadow: 1px 1px|}]; */
/* [%css {|box-shadow: 0 0 black|}]; */
/* [%css {|box-shadow: 1px 2px 3px black|}]; */
```

The comment says "not supported in the CSS Parser" but the grammar spec is
`{2,4}` lengths, and the cx2 tests prove 2-length and 3-length forms parse
correctly. The comment appears **stale**.

**Action**: Uncomment these tests and verify they work in the `[%css]` path.
If they fail, the issue is in `Property_to_runtime.re`'s `render_box_shadow`
(which handles 2, 3, and 4-length cases), not the parser. Fix accordingly.

### B3. Runtime Always Emits 4 Length Values

`Shadow.box` (`Css_types.ml:3687–3699`) always outputs all four lengths
(defaulting absent ones to `zero`): `x y blur spread color [inset]`.

For `box-shadow: 1px 1px`, the runtime would emit `1px 1px 0 0 currentColor`.
This is semantically equivalent but verbose.

**Fix (optional)**: Conditionally omit trailing zeros. Low priority since the
cx2 path preserves original compact CSS.

### B4. Partial Interpolation Extraction

Documented TODO in `Interpolation_extraction_test.re` — partial interpolation
within box-shadow (e.g., `0 1px 0 0 $(myColor)`) can't determine the type
module for the interpolated variable. Full-value interpolation (`$(shadow)`)
works.

**Action**: This is a known architectural limitation. No immediate fix needed,
but track it for future work on AST-walking interpolation extraction.

---

## Files to Change

| Issue | File | Change |
|-------|------|--------|
| A1 | `packages/ppx/src/Property_to_runtime.re:4031–4050` | Fix variable names |
| A2 | `packages/ppx/src/Property_to_runtime.re` | Add handlers or document |
| A3 | `packages/ppx/test/cx2-support/all-interpolations.t/input.re` | Investigate + uncomment |
| A4 | `packages/ppx/test/cx2-support/animations.t/` | Add shorthand+interp test |
| B1 | `packages/css-grammar/lib/Parser.ml:13122–13125` | Fix shadow grammar |
| B2 | `packages/ppx/test/css-support/backgrounds-and-borders-module.t/input.re:172–175` | Uncomment tests |
| B3 | `packages/runtime/native/shared/Css_types.ml:3687–3699` | Optional optimization |

## Verification

```bash
make test-css-grammar      # Grammar validation
make test-ppx-native       # Runtime rendering (animation shorthand unit tests)
make test-css-support      # [%css] snapshots (box-shadow tests)
make test-cx2-support      # [%cx2] snapshots (animation + box-shadow)
dune build                 # Full build
```

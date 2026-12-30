Regression test for cx2 deep-nested selector atomization.

When a [%css ...] block contains a Style_rule nested inside another
Style_rule (depth >= 2 of selector nesting), every parent prelude must
be merged into the inner selector when atomizing for static extraction.

`extract_atomic_rules` (packages/ppx/src/Css_file.re) threads the
accumulated parent prelude through its recursion and merges each child
selector into it via `Selector_nesting.compute_new_prefix`, so `&`,
`::pseudo-element`, and descendant combinators all resolve correctly at
any depth. See styled-ppx-bug-report-4.md.

Selectors covered here:
- single                -> :hover                 (control, single-level)
- twoLevel              -> :focus-visible::after  (pseudo-element under pseudo-class)
- twoLevelPseudoClass   -> :hover:focus           (pseudo-class under pseudo-class)
- threeLevel            -> :hover .child:focus    (three levels with descendant)
- descendantUnderPseudo -> :hover .child          (descendant under pseudo-class)

  $ ../../../standalone.exe --impl input.ml -o output.ml
  $ cat output.ml
  [@@@css ".css-ixekk8{color:red;}.css-ixekk8:hover{color:blue;}"]
  [@@@css
    ".css-1ced2gf{color:red;}.css-1ced2gf:focus-visible::after{content:\"\";}"]
  [@@@css ".css-xhiglj{color:red;}.css-xhiglj:hover:focus{color:green;}"]
  [@@@css
    ".css-unsy0d{color:red;}.css-unsy0d:hover .child:focus{color:green;}"]
  [@@@css ".css-10n0osl{color:red;}.css-10n0osl:hover .child{color:blue;}"]
  [@@@css.classes
    [("css-ixekk8", 0, "input.ml:9");
    ("css-1ced2gf", 1, "input.ml:19");
    ("css-xhiglj", 2, "input.ml:31");
    ("css-unsy0d", 3, "input.ml:43");
    ("css-10n0osl", 4, "input.ml:57")]]
  [@@@css.bindings
    [("Input.single", "css-ixekk8");
    ("Input.twoLevel", "css-1ced2gf");
    ("Input.twoLevelPseudoClass", "css-xhiglj");
    ("Input.threeLevel", "css-unsy0d");
    ("Input.descendantUnderPseudo", "css-10n0osl")]]
  let single = CSS.make "css-ixekk8" []
  let twoLevel = CSS.make "css-1ced2gf" []
  let twoLevelPseudoClass = CSS.make "css-xhiglj" []
  let threeLevel = CSS.make "css-unsy0d" []
  let descendantUnderPseudo = CSS.make "css-10n0osl" []

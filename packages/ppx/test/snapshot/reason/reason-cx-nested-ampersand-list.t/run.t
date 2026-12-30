Regression test for `&` compounding in nested selector lists under static
extraction. See styled-ppx-extraction-nested-ampersand-bug.md.

A comma-separated `&` selector list nested two levels deep under a
multi-segment parent selector (`tbody { tr:first-child td { &:first-child,
&:last-child { ... } } }`) must compound `&` with the parent's last segment
(`td:first-child`), not join it with a descendant combinator
(`td :first-child`). The runtime (emotion) path always compounded correctly;
only the extracted stylesheet was wrong.

`Selector_nesting.pop_last_selector` now flattens nested combinator trees
before popping, so the popped segment is always the rightmost compound.

  $ ../../../standalone.exe --impl input.ml -o output.ml
  $ cat output.ml
  [@@@css
    ".css-15btxau tbody tr:first-child td{border-top:1px solid gray;}.css-15btxau tbody tr:first-child td:first-child{border-top:1px solid transparent;}.css-15btxau tbody tr:first-child td:last-child{border-top:1px solid transparent;}"]
  [@@@css ".css-1tsy52q tbody tr:first-child td:first-child{color:red;}"]
  [@@@css
    ".css-1vaqfvn ul li:hover::before{content:\"\";}.css-1vaqfvn ul li:hover::after{content:\"\";}"]
  [@@@css.classes
    [("css-15btxau", 0, "input.ml:12");
    ("css-1tsy52q", 1, "input.ml:26");
    ("css-1vaqfvn", 2, "input.ml:39")]]
  [@@@css.bindings
    [("Input.table", "css-15btxau");
    ("Input.single", "css-1tsy52q");
    ("Input.compoundParent", "css-1vaqfvn")]]
  let table = CSS.make "css-15btxau" []
  let single = CSS.make "css-1tsy52q" []
  let compoundParent = CSS.make "css-1vaqfvn" []

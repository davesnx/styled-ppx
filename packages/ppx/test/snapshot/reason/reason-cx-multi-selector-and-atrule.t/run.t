Coverage for cx2 atomization edge cases.

Multi-selector preludes must split into one atom per selector at every depth
(CSS-nesting Cartesian semantics). Nested at-rules must carry the parent
selector chain into the at-rule's contents instead of dropping it.

  $ ../../../standalone.exe --impl input.ml -o output.ml
  $ cat output.ml
  [@@@css ".css-w1o3wh .a{color:red;}.css-w1o3wh .b{color:red;}"]
  [@@@css
    ".css-1t4avfz .parent .a{color:blue;}.css-1t4avfz .parent .b{color:blue;}"]
  [@@@css
    ".css-u2lmbm .a .c{color:green;}.css-u2lmbm .a .d{color:green;}.css-u2lmbm .b .c{color:green;}.css-u2lmbm .b .d{color:green;}"]
  [@@@css
    ".css-4yoep7 .a{color:red;}.css-4yoep7 .a:hover{color:blue;}.css-4yoep7 .b{color:red;}.css-4yoep7 .b:hover{color:blue;}"]
  [@@@css "@media (min-width: 768px) {.css-15ibqif .a{color:red;}}"]
  [@@@css "@media (max-width: 600px) {.css-1o82hhq .a .b{color:red;}}"]
  [@@@css
    ".css-1h7ibc6 .a{color:black;}@media (max-width: 600px) {.css-1h7ibc6 .a{color:red;}.css-1h7ibc6 .a:hover{color:blue;}}"]
  [@@@css.classes
    [("css-w1o3wh", 0, "input.ml:12");
    ("css-1t4avfz", 1, "input.ml:20");
    ("css-u2lmbm", 2, "input.ml:31");
    ("css-4yoep7", 3, "input.ml:43");
    ("css-15ibqif", 4, "input.ml:56");
    ("css-1o82hhq", 5, "input.ml:67");
    ("css-1h7ibc6", 6, "input.ml:81")]]
  [@@@css.bindings
    [("Input.multiTop", "css-w1o3wh");
    ("Input.multiNested", "css-1t4avfz");
    ("Input.cartesian", "css-u2lmbm");
    ("Input.multiMixed", "css-4yoep7");
    ("Input.mediaUnderSelector", "css-15ibqif");
    ("Input.mediaDeep", "css-1o82hhq");
    ("Input.mediaWithNested", "css-1h7ibc6")]]
  let multiTop = CSS.make "css-w1o3wh" []
  let multiNested = CSS.make "css-1t4avfz" []
  let cartesian = CSS.make "css-u2lmbm" []
  let multiMixed = CSS.make "css-4yoep7" []
  let mediaUnderSelector = CSS.make "css-15ibqif" []
  let mediaDeep = CSS.make "css-1o82hhq" []
  let mediaWithNested = CSS.make "css-1h7ibc6" []

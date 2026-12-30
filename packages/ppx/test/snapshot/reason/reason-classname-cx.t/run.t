  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css ".css-1tjkrxm{color:blue;}"];
  [@css ".css-1xuz6q3{background-color:green;}"];
  [@css.classes
    [("css-1tjkrxm", 0, "output.ml:4"), ("css-1xuz6q3", 1, "output.ml:5")]
  ];
  [@css.bindings
    [
      ("Output.cssRule", "css-1tjkrxm"),
      ("Output.classNameWithCss", "css-1xuz6q3"),
    ]
  ];
  let className = [%cx "display: block;"];
  let classNameWithMultiLine = [%cx {| display: block; |}];
  let classNameWithArray = [%cx [|cssProperty|]];
  let cssRule = CSS.make("css-1tjkrxm", []);
  let classNameWithCss = [%cx [|cssRule, CSS.make("css-1xuz6q3", [])|]];

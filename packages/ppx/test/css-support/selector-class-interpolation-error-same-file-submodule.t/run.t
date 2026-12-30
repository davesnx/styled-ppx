A dotted selector ref can resolve to an earlier string literal in a same-file
submodule instead of being emitted as a cross-module sentinel.

  $ cat > dune-project << EOF
  > (lang dune 3.10)
  > EOF

  $ cat > dune << EOF
  > (executable
  >  (name input)
  >  (libraries styled-ppx.native)
  >  (preprocess (pps styled-ppx)))
  > EOF

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css ".css-1qxdqvx{color:red;}"];
  [@css ".css-jzj7ez.plain-string-selector{color:blue;}"];
  [@css.classes
    [("css-1qxdqvx", 0, "input.re:2"), ("css-jzj7ez", 1, "input.re:6")]
  ];
  [@css.bindings
    [("Input.Css.marker", "css-1qxdqvx"), ("Input.wrapper", "css-jzj7ez")]
  ];
  module Css = {
    let marker = CSS.make("css-1qxdqvx", []);
    let notCx2 = "plain-string-selector";
  };
  
  let wrapper = CSS.make("css-jzj7ez", []);
  
  let _ = (Css.marker, Css.notCx2, wrapper);

  $ dune build

Same-file submodule binding shadowing follows structure order: a later
`let marker` inside `module Css` replaces the earlier binding for subsequent
`$(Css.marker)` selector refs.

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
  [@css ".css-ci4t7n{color:green;}"];
  [@css ".css-1h2p2kp.css-ci4t7n{color:blue;}"];
  [@css.classes
    [
      ("css-1qxdqvx", 0, "input.re:2"),
      ("css-ci4t7n", 1, "input.re:5"),
      ("css-1h2p2kp", 2, "input.re:8"),
    ]
  ];
  [@css.bindings
    [("Input.Css.marker", "css-ci4t7n"), ("Input.wrapper", "css-1h2p2kp")]
  ];
  module Css = {
    let marker = CSS.make("css-1qxdqvx", []);
    let _ = marker;
  
    let marker = CSS.make("css-ci4t7n", []);
  };
  
  let wrapper = CSS.make("css-1h2p2kp", []);
  
  let _ = (Css.marker, wrapper);

  $ dune build

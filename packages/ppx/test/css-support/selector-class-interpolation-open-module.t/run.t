Same-file open statements participate in selector interpolation. After
`open Css`, bare `$(marker)` resolves to the earlier `Css.marker` binding.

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
  [@css ".css-7yeyjg.css-1qxdqvx{color:blue;}"];
  [@css.classes
    [("css-1qxdqvx", 0, "input.re:2"), ("css-7yeyjg", 1, "input.re:8")]
  ];
  [@css.bindings
    [("Input.Css.marker", "css-1qxdqvx"), ("Input.wrapper", "css-7yeyjg")]
  ];
  module Css = {
    let marker = CSS.make("css-1qxdqvx", []);
  };
  
  open Css;
  let _ = marker;
  
  let wrapper = CSS.make("css-7yeyjg", []);
  
  let _ = (Css.marker, wrapper);

  $ dune build

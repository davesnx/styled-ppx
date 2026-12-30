Inside `module Css`, `$(Css.marker)` is not a self-reference. The bare
`$(marker)` form is the local self-module reference; `$(Css.marker)` is treated
as an external path unless another enclosing `Css` module exists.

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
  [@css ".css-1pnl8b5.\000Css.marker\000{color:blue;}"];
  [@css.classes
    [("css-1qxdqvx", 0, "input.re:2"), ("css-1pnl8b5", 1, "input.re:4")]
  ];
  [@css.bindings
    [
      ("Input.Css.marker", "css-1qxdqvx"),
      ("Input.Css.wrapper", "css-1pnl8b5"),
    ]
  ];
  [@css.refs [("Css.marker", "input.re", 5, 8, 18)]];
  
  let _: CSS.styles = Css.marker;
  module Css = {
    let marker = CSS.make("css-1qxdqvx", []);
  
    let wrapper = CSS.make("css-1pnl8b5", []);
  };
  
  let _ = (Css.marker, Css.wrapper);

  $ dune build
  File "input.re", line 5, characters 8-18:
  5 |     &.$(Css.marker) { color: blue; }
              ^^^^^^^^^^
  Error: Unbound module Css
  [1]

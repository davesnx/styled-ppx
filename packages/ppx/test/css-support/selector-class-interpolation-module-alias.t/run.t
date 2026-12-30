Same-file module aliases are expanded by selector interpolation. The resolver
knows `module Styles = Css`, so `$(Styles.marker)` resolves to the same class
chain as `$(Css.marker)` without emitting a cross-module sentinel.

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
  [@css ".css-1l8vj5.css-1qxdqvx{color:blue;}"];
  [@css ".css-181b3jb{color:green;}"];
  [@css ".css-hhcrdh.css-181b3jb{color:purple;}"];
  [@css.classes
    [
      ("css-1qxdqvx", 0, "input.re:2"),
      ("css-1l8vj5", 1, "input.re:7"),
      ("css-181b3jb", 2, "input.re:13"),
      ("css-hhcrdh", 3, "input.re:18"),
    ]
  ];
  [@css.bindings
    [
      ("Input.Css.marker", "css-1qxdqvx"),
      ("Input.wrapper", "css-1l8vj5"),
      ("Input.Theme.Css.marker", "css-181b3jb"),
      ("Input.Theme.wrapper", "css-hhcrdh"),
    ]
  ];
  module Css = {
    let marker = CSS.make("css-1qxdqvx", []);
  };
  
  module Styles = Css;
  
  let wrapper = CSS.make("css-1l8vj5", []);
  
  module Theme = {
    module Css = {
      let marker = CSS.make("css-181b3jb", []);
    };
  
    module Styles = Css;
  
    let wrapper = CSS.make("css-hhcrdh", []);
  };
  
  let _ = (Css.marker, wrapper, Theme.Css.marker, Theme.wrapper);

  $ dune build

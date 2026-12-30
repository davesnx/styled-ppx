Same-file submodule selector interpolation resolves locally instead of being
emitted as a cross-module sentinel.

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
  [@css ".css-1pg5y6w.css-1qxdqvx{color:orange;}"];
  [@css ".css-15gkgjd.css-1qxdqvx{font-weight:bold;}"];
  [@css ".css-181b3jb{color:green;}"];
  [@css ".css-8tcj8g.css-181b3jb{color:blue;}"];
  [@css.classes
    [
      ("css-1qxdqvx", 0, "input.re:2"),
      ("css-1pg5y6w", 1, "input.re:4"),
      ("css-15gkgjd", 2, "input.re:9"),
      ("css-181b3jb", 3, "input.re:15"),
      ("css-8tcj8g", 4, "input.re:19"),
    ]
  ];
  [@css.bindings
    [
      ("Input.Css.marker", "css-1qxdqvx"),
      ("Input.Css.wrapper", "css-1pg5y6w"),
      ("Input.wrapper", "css-15gkgjd"),
      ("Input.Theme.Css.marker", "css-181b3jb"),
      ("Input.Theme.Components.wrapper", "css-8tcj8g"),
    ]
  ];
  module Css = {
    let marker = CSS.make("css-1qxdqvx", []);
  
    let wrapper = CSS.make("css-1pg5y6w", []);
  };
  
  let wrapper = CSS.make("css-15gkgjd", []);
  
  module Theme = {
    module Css = {
      let marker = CSS.make("css-181b3jb", []);
    };
  
    module Components = {
      let wrapper = CSS.make("css-8tcj8g", []);
    };
  };
  
  let _ = (
    Css.marker,
    Css.wrapper,
    wrapper,
    Theme.Css.marker,
    Theme.Components.wrapper,
  );

  $ dune build

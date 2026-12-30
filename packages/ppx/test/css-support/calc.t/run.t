This test ensures the ppx generates the correct output against styled-ppx.native
If this test fail means that the module is not in sync with the ppx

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
  [@css ".css-kd4g7q{width:calc(50% + 4px);}"];
  [@css ".css-192zqs4{width:calc(20px - 10px);}"];
  [@css ".css-875ir9{width:calc(100vh - calc(2rem + 120px));}"];
  [@css ".css-10lehzj{width:calc(100vh * 2);}"];
  [@css ".css-jgyxtk{width:calc(2 * 120px);}"];
  [@css.classes
    [
      ("css-kd4g7q", 0, "input.re:1"),
      ("css-192zqs4", 1, "input.re:2"),
      ("css-875ir9", 2, "input.re:3"),
      ("css-10lehzj", 3, "input.re:4"),
      ("css-jgyxtk", 4, "input.re:5"),
    ]
  ];
  CSS.make("css-kd4g7q", []);
  CSS.make("css-192zqs4", []);
  CSS.make("css-875ir9", []);
  CSS.make("css-10lehzj", []);
  CSS.make("css-jgyxtk", []);

  $ dune build

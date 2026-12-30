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

  $ dune build

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css ".css-10931kw{scroll-behavior:auto;}"];
  [@css ".css-vb1oh5{scroll-behavior:smooth;}"];
  [@css.classes
    [("css-10931kw", 0, "input.re:2"), ("css-vb1oh5", 1, "input.re:3")]
  ];
  
  CSS.make("css-10931kw", []);
  CSS.make("css-vb1oh5", []);

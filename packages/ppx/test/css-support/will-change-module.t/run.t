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
  [@css ".css-iy54ae{will-change:scroll-position;}"];
  [@css ".css-9ph5pc{will-change:contents;}"];
  [@css ".css-13ohu27{will-change:transform;}"];
  [@css ".css-1oyuoos{will-change:top, left;}"];
  [@css.classes
    [
      ("css-iy54ae", 0, "input.re:2"),
      ("css-9ph5pc", 1, "input.re:3"),
      ("css-13ohu27", 2, "input.re:4"),
      ("css-1oyuoos", 3, "input.re:5"),
    ]
  ];
  
  CSS.make("css-iy54ae", []);
  CSS.make("css-9ph5pc", []);
  CSS.make("css-13ohu27", []);
  CSS.make("css-1oyuoos", []);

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
  [@css ".css-1jst9iv{display:run-in;}"];
  [@css ".css-1nydmp5{display:flow;}"];
  [@css ".css-1vrddau{display:flow-root;}"];
  [@css.classes
    [
      ("css-1jst9iv", 0, "input.re:2"),
      ("css-1nydmp5", 1, "input.re:3"),
      ("css-1vrddau", 2, "input.re:4"),
    ]
  ];
  
  CSS.make("css-1jst9iv", []);
  CSS.make("css-1nydmp5", []);
  CSS.make("css-1vrddau", []);

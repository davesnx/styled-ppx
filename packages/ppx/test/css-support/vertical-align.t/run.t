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
  [@css ".css-1lzsso6{vertical-align:baseline;}"];
  [@css ".css-1kb797{vertical-align:sub;}"];
  [@css ".css-13n0aiy{vertical-align:super;}"];
  [@css ".css-z3hhsk{vertical-align:top;}"];
  [@css ".css-1u4t2nn{vertical-align:text-top;}"];
  [@css ".css-1yjnbz6{vertical-align:middle;}"];
  [@css ".css-m0c44d{vertical-align:bottom;}"];
  [@css ".css-r3t17j{vertical-align:text-bottom;}"];
  [@css.classes
    [
      ("css-1lzsso6", 0, "input.re:1"),
      ("css-1kb797", 1, "input.re:2"),
      ("css-13n0aiy", 2, "input.re:3"),
      ("css-z3hhsk", 3, "input.re:4"),
      ("css-1u4t2nn", 4, "input.re:5"),
      ("css-1yjnbz6", 5, "input.re:6"),
      ("css-m0c44d", 6, "input.re:7"),
      ("css-r3t17j", 7, "input.re:8"),
    ]
  ];
  CSS.make("css-1lzsso6", []);
  CSS.make("css-1kb797", []);
  CSS.make("css-13n0aiy", []);
  CSS.make("css-z3hhsk", []);
  CSS.make("css-1u4t2nn", []);
  CSS.make("css-1yjnbz6", []);
  CSS.make("css-m0c44d", []);
  CSS.make("css-r3t17j", []);

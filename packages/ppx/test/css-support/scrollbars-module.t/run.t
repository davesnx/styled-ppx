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
  [@css ".css-g9wth4{scrollbar-color:auto;}"];
  [@css ".css-1rtoqbd{scrollbar-color:red blue;}"];
  [@css ".css-2aqtfz{scrollbar-width:auto;}"];
  [@css ".css-88sb9b{scrollbar-width:thin;}"];
  [@css ".css-thm18g{scrollbar-width:none;}"];
  [@css.classes
    [
      ("css-g9wth4", 0, "input.re:2"),
      ("css-1rtoqbd", 1, "input.re:3"),
      ("css-2aqtfz", 2, "input.re:4"),
      ("css-88sb9b", 3, "input.re:5"),
      ("css-thm18g", 4, "input.re:6"),
    ]
  ];
  
  CSS.make("css-g9wth4", []);
  CSS.make("css-1rtoqbd", []);
  CSS.make("css-2aqtfz", []);
  CSS.make("css-88sb9b", []);
  CSS.make("css-thm18g", []);

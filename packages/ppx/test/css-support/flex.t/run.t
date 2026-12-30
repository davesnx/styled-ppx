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
  [@css ".css-14zipf1{-webkit-flex:auto;-ms-flex:auto;flex:auto;}"];
  [@css ".css-19s2w64{-webkit-flex:initial;-ms-flex:initial;flex:initial;}"];
  [@css ".css-1v2pby2{-webkit-flex:none;-ms-flex:none;flex:none;}"];
  [@css ".css-eq7sj8{-webkit-flex:2;-ms-flex:2;flex:2;}"];
  [@css ".css-n2soye{-webkit-flex:10em;-ms-flex:10em;flex:10em;}"];
  [@css ".css-q3n2bf{-webkit-flex:30%;-ms-flex:30%;flex:30%;}"];
  [@css
    ".css-14e8qvt{-webkit-flex:min-content;-ms-flex:min-content;flex:min-content;}"
  ];
  [@css ".css-1xcy5bx{-webkit-flex:1 30px;-ms-flex:1 30px;flex:1 30px;}"];
  [@css ".css-7tbvwi{-webkit-flex:2 2;-ms-flex:2 2;flex:2 2;}"];
  [@css ".css-ap39u0{-webkit-flex:2 2 10%;-ms-flex:2 2 10%;flex:2 2 10%;}"];
  [@css ".css-9cy0jz{-webkit-flex:2 2 10em;-ms-flex:2 2 10em;flex:2 2 10em;}"];
  [@css
    ".css-klda1u{-webkit-flex:2 2 min-content;-ms-flex:2 2 min-content;flex:2 2 min-content;}"
  ];
  [@css.classes
    [
      ("css-14zipf1", 0, "input.re:2"),
      ("css-19s2w64", 1, "input.re:3"),
      ("css-1v2pby2", 2, "input.re:4"),
      ("css-eq7sj8", 3, "input.re:8"),
      ("css-n2soye", 4, "input.re:11"),
      ("css-q3n2bf", 5, "input.re:12"),
      ("css-14e8qvt", 6, "input.re:13"),
      ("css-1xcy5bx", 7, "input.re:16"),
      ("css-7tbvwi", 8, "input.re:19"),
      ("css-ap39u0", 9, "input.re:22"),
      ("css-9cy0jz", 10, "input.re:23"),
      ("css-klda1u", 11, "input.re:24"),
    ]
  ];
  
  CSS.make("css-14zipf1", []);
  CSS.make("css-19s2w64", []);
  CSS.make("css-1v2pby2", []);
  
  CSS.make("css-eq7sj8", []);
  
  CSS.make("css-n2soye", []);
  CSS.make("css-q3n2bf", []);
  CSS.make("css-14e8qvt", []);
  
  CSS.make("css-1xcy5bx", []);
  
  CSS.make("css-7tbvwi", []);
  
  CSS.make("css-ap39u0", []);
  CSS.make("css-9cy0jz", []);
  CSS.make("css-klda1u", []);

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
  [@css ".css-cpoyap{pointer-events:auto;}"];
  [@css ".css-1w4r22k{pointer-events:visiblePainted;}"];
  [@css ".css-1qrb5we{pointer-events:visibleFill;}"];
  [@css ".css-1tfzfz7{pointer-events:visibleStroke;}"];
  [@css ".css-3mnsg4{pointer-events:visible;}"];
  [@css ".css-18yjc3m{pointer-events:painted;}"];
  [@css ".css-1y2xi8l{pointer-events:fill;}"];
  [@css ".css-smkk75{pointer-events:stroke;}"];
  [@css ".css-cmqv54{pointer-events:all;}"];
  [@css ".css-17506da{pointer-events:none;}"];
  [@css.classes
    [
      ("css-cpoyap", 0, "input.re:67"),
      ("css-1w4r22k", 1, "input.re:69"),
      ("css-1qrb5we", 2, "input.re:70"),
      ("css-1tfzfz7", 3, "input.re:71"),
      ("css-3mnsg4", 4, "input.re:72"),
      ("css-18yjc3m", 5, "input.re:73"),
      ("css-1y2xi8l", 6, "input.re:74"),
      ("css-smkk75", 7, "input.re:75"),
      ("css-cmqv54", 8, "input.re:76"),
      ("css-17506da", 9, "input.re:77"),
    ]
  ];
  
  CSS.make("css-cpoyap", []);
  
  CSS.make("css-1w4r22k", []);
  CSS.make("css-1qrb5we", []);
  CSS.make("css-1tfzfz7", []);
  CSS.make("css-3mnsg4", []);
  CSS.make("css-18yjc3m", []);
  CSS.make("css-1y2xi8l", []);
  CSS.make("css-smkk75", []);
  CSS.make("css-cmqv54", []);
  CSS.make("css-17506da", []);

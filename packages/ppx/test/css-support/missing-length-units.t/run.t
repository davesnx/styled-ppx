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
  [@css ".css-dzycj3{width:1cap;}"];
  [@css ".css-f2q58s{width:2.5cap;}"];
  [@css ".css-qoeh0e{width:1ic;}"];
  [@css ".css-jaodd9{width:3.5ic;}"];
  [@css ".css-1w9jc30{width:1lh;}"];
  [@css ".css-13r2ncy{width:2lh;}"];
  [@css ".css-1hwev7j{width:1rcap;}"];
  [@css ".css-ygxwup{width:1rch;}"];
  [@css ".css-r59yaw{width:1rex;}"];
  [@css ".css-168ucml{width:1ric;}"];
  [@css ".css-1p7q67c{width:1rlh;}"];
  [@css ".css-f1ttlw{width:50vb;}"];
  [@css ".css-1u8nyhw{width:50vi;}"];
  [@css ".css-beip8t{width:40Q;}"];
  [@css ".css-528c6a{height:10lh;}"];
  [@css ".css-1hecu9c{margin:2cap;}"];
  [@css ".css-1x682tb{padding:5ic;}"];
  [@css ".css-1rsiznm{font-size:1.5lh;}"];
  [@css ".css-m0zhds{line-height:2rlh;}"];
  [@css.classes
    [
      ("css-dzycj3", 0, "input.re:4"),
      ("css-f2q58s", 1, "input.re:5"),
      ("css-qoeh0e", 2, "input.re:8"),
      ("css-jaodd9", 3, "input.re:9"),
      ("css-1w9jc30", 4, "input.re:12"),
      ("css-13r2ncy", 5, "input.re:13"),
      ("css-1hwev7j", 6, "input.re:16"),
      ("css-ygxwup", 7, "input.re:19"),
      ("css-r59yaw", 8, "input.re:22"),
      ("css-168ucml", 9, "input.re:25"),
      ("css-1p7q67c", 10, "input.re:28"),
      ("css-f1ttlw", 11, "input.re:31"),
      ("css-1u8nyhw", 12, "input.re:34"),
      ("css-beip8t", 13, "input.re:37"),
      ("css-528c6a", 14, "input.re:40"),
      ("css-1hecu9c", 15, "input.re:41"),
      ("css-1x682tb", 16, "input.re:42"),
      ("css-1rsiznm", 17, "input.re:43"),
      ("css-m0zhds", 18, "input.re:44"),
    ]
  ];
  
  CSS.make("css-dzycj3", []);
  CSS.make("css-f2q58s", []);
  
  CSS.make("css-qoeh0e", []);
  CSS.make("css-jaodd9", []);
  
  CSS.make("css-1w9jc30", []);
  CSS.make("css-13r2ncy", []);
  
  CSS.make("css-1hwev7j", []);
  
  CSS.make("css-ygxwup", []);
  
  CSS.make("css-r59yaw", []);
  
  CSS.make("css-168ucml", []);
  
  CSS.make("css-1p7q67c", []);
  
  CSS.make("css-f1ttlw", []);
  
  CSS.make("css-1u8nyhw", []);
  
  CSS.make("css-beip8t", []);
  
  CSS.make("css-528c6a", []);
  CSS.make("css-1hecu9c", []);
  CSS.make("css-1x682tb", []);
  CSS.make("css-1rsiznm", []);
  CSS.make("css-m0zhds", []);

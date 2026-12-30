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
  [@css ".css-6jf6l8{-webkit-print-color-adjust:economy;color-adjust:economy;}"];
  [@css ".css-1bfy1ri{-webkit-print-color-adjust:exact;color-adjust:exact;}"];
  [@css ".css-80uhrt{forced-color-adjust:auto;}"];
  [@css ".css-1spbvc9{forced-color-adjust:none;}"];
  [@css ".css-q9luic{forced-color-adjust:preserve-parent-color;}"];
  [@css ".css-1q0mlz0{color-scheme:normal;}"];
  [@css ".css-1dmdrw3{color-scheme:light;}"];
  [@css ".css-1qgncgo{color-scheme:dark;}"];
  [@css ".css-14tljca{color-scheme:light dark;}"];
  [@css ".css-indrb1{color-scheme:dark light;}"];
  [@css ".css-5wz3ha{color-scheme:only light;}"];
  [@css ".css-usvzrx{color-scheme:light only;}"];
  [@css ".css-1q13pyv{color-scheme:light light;}"];
  [@css ".css-1iobn2m{color-scheme:dark dark;}"];
  [@css ".css-hd3omx{color-scheme:light purple;}"];
  [@css ".css-13ttaxa{color-scheme:purple dark interesting;}"];
  [@css ".css-ln9pug{color-scheme:none;}"];
  [@css ".css-11ac39w{color-scheme:light none;}"];
  [@css.classes
    [
      ("css-6jf6l8", 0, "input.re:2"),
      ("css-1bfy1ri", 1, "input.re:3"),
      ("css-80uhrt", 2, "input.re:4"),
      ("css-1spbvc9", 3, "input.re:5"),
      ("css-q9luic", 4, "input.re:6"),
      ("css-1q0mlz0", 5, "input.re:7"),
      ("css-1dmdrw3", 6, "input.re:8"),
      ("css-1qgncgo", 7, "input.re:9"),
      ("css-14tljca", 8, "input.re:10"),
      ("css-indrb1", 9, "input.re:11"),
      ("css-5wz3ha", 10, "input.re:12"),
      ("css-usvzrx", 11, "input.re:13"),
      ("css-1q13pyv", 12, "input.re:14"),
      ("css-1iobn2m", 13, "input.re:15"),
      ("css-hd3omx", 14, "input.re:16"),
      ("css-13ttaxa", 15, "input.re:17"),
      ("css-ln9pug", 16, "input.re:18"),
      ("css-11ac39w", 17, "input.re:19"),
    ]
  ];
  
  CSS.make("css-6jf6l8", []);
  CSS.make("css-1bfy1ri", []);
  CSS.make("css-80uhrt", []);
  CSS.make("css-1spbvc9", []);
  CSS.make("css-q9luic", []);
  CSS.make("css-1q0mlz0", []);
  CSS.make("css-1dmdrw3", []);
  CSS.make("css-1qgncgo", []);
  CSS.make("css-14tljca", []);
  CSS.make("css-indrb1", []);
  CSS.make("css-5wz3ha", []);
  CSS.make("css-usvzrx", []);
  CSS.make("css-1q13pyv", []);
  CSS.make("css-1iobn2m", []);
  CSS.make("css-hd3omx", []);
  CSS.make("css-13ttaxa", []);
  CSS.make("css-ln9pug", []);
  CSS.make("css-11ac39w", []);

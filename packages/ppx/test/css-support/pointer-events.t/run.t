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
  [@css ".css-8noun4{touch-action:auto;}"];
  [@css ".css-1ch0aka{touch-action:none;}"];
  [@css ".css-1wv1as7{touch-action:pan-x;}"];
  [@css ".css-1dwr7ja{touch-action:pan-y;}"];
  [@css ".css-7qz130{touch-action:pan-x pan-y;}"];
  [@css ".css-2s3fud{touch-action:manipulation;}"];
  [@css ".css-1ojgrwp{touch-action:pan-left;}"];
  [@css ".css-yes08x{touch-action:pan-right;}"];
  [@css ".css-9e4t1a{touch-action:pan-up;}"];
  [@css ".css-1gytj6u{touch-action:pan-down;}"];
  [@css ".css-wr3z99{touch-action:pan-left pan-up;}"];
  [@css ".css-3rfr5z{touch-action:pinch-zoom;}"];
  [@css ".css-efy34a{touch-action:pan-x pinch-zoom;}"];
  [@css ".css-1bcq8pq{touch-action:pan-y pinch-zoom;}"];
  [@css ".css-lx0bd6{touch-action:pan-x pan-y pinch-zoom;}"];
  [@css.classes
    [
      ("css-8noun4", 0, "input.re:2"),
      ("css-1ch0aka", 1, "input.re:3"),
      ("css-1wv1as7", 2, "input.re:4"),
      ("css-1dwr7ja", 3, "input.re:5"),
      ("css-7qz130", 4, "input.re:6"),
      ("css-2s3fud", 5, "input.re:7"),
      ("css-1ojgrwp", 6, "input.re:10"),
      ("css-yes08x", 7, "input.re:11"),
      ("css-9e4t1a", 8, "input.re:12"),
      ("css-1gytj6u", 9, "input.re:13"),
      ("css-wr3z99", 10, "input.re:14"),
      ("css-3rfr5z", 11, "input.re:17"),
      ("css-efy34a", 12, "input.re:18"),
      ("css-1bcq8pq", 13, "input.re:19"),
      ("css-lx0bd6", 14, "input.re:20"),
    ]
  ];
  
  CSS.make("css-8noun4", []);
  CSS.make("css-1ch0aka", []);
  CSS.make("css-1wv1as7", []);
  CSS.make("css-1dwr7ja", []);
  CSS.make("css-7qz130", []);
  CSS.make("css-2s3fud", []);
  
  CSS.make("css-1ojgrwp", []);
  CSS.make("css-yes08x", []);
  CSS.make("css-9e4t1a", []);
  CSS.make("css-1gytj6u", []);
  CSS.make("css-wr3z99", []);
  
  CSS.make("css-3rfr5z", []);
  CSS.make("css-efy34a", []);
  CSS.make("css-1bcq8pq", []);
  CSS.make("css-lx0bd6", []);

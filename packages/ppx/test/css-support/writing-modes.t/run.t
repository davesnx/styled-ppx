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
  [@css ".css-3iknkx{direction:ltr;}"];
  [@css ".css-13ctvpv{direction:rtl;}"];
  [@css ".css-1kg5am7{unicode-bidi:normal;}"];
  [@css ".css-fr24yt{unicode-bidi:embed;}"];
  [@css ".css-yu9jll{unicode-bidi:isolate;}"];
  [@css ".css-123qs5g{unicode-bidi:bidi-override;}"];
  [@css ".css-zp62ei{unicode-bidi:isolate-override;}"];
  [@css ".css-34nmcy{unicode-bidi:plaintext;}"];
  [@css
    ".css-ts7obr{-webkit-writing-mode:horizontal-tb;-ms-writing-mode:horizontal-tb;writing-mode:horizontal-tb;}"
  ];
  [@css
    ".css-1wtf38j{-webkit-writing-mode:vertical-rl;-ms-writing-mode:vertical-rl;writing-mode:vertical-rl;}"
  ];
  [@css
    ".css-s7b2d9{-webkit-writing-mode:vertical-lr;-ms-writing-mode:vertical-lr;writing-mode:vertical-lr;}"
  ];
  [@css ".css-1nz625a{text-orientation:mixed;}"];
  [@css ".css-1v1aypa{text-orientation:upright;}"];
  [@css ".css-ru7ls5{text-orientation:sideways;}"];
  [@css ".css-1xkkcqa{text-combine-upright:none;}"];
  [@css ".css-1vp1m2u{text-combine-upright:all;}"];
  [@css
    ".css-v3mk88{-webkit-writing-mode:sideways-rl;-ms-writing-mode:sideways-rl;writing-mode:sideways-rl;}"
  ];
  [@css
    ".css-1scn5r4{-webkit-writing-mode:sideways-lr;-ms-writing-mode:sideways-lr;writing-mode:sideways-lr;}"
  ];
  [@css ".css-15c36tm{text-combine-upright:digits 2;}"];
  [@css.classes
    [
      ("css-3iknkx", 0, "input.re:2"),
      ("css-13ctvpv", 1, "input.re:3"),
      ("css-1kg5am7", 2, "input.re:4"),
      ("css-fr24yt", 3, "input.re:5"),
      ("css-yu9jll", 4, "input.re:6"),
      ("css-123qs5g", 5, "input.re:7"),
      ("css-zp62ei", 6, "input.re:8"),
      ("css-34nmcy", 7, "input.re:9"),
      ("css-ts7obr", 8, "input.re:10"),
      ("css-1wtf38j", 9, "input.re:11"),
      ("css-s7b2d9", 10, "input.re:12"),
      ("css-1nz625a", 11, "input.re:13"),
      ("css-1v1aypa", 12, "input.re:14"),
      ("css-ru7ls5", 13, "input.re:15"),
      ("css-1xkkcqa", 14, "input.re:16"),
      ("css-1vp1m2u", 15, "input.re:17"),
      ("css-v3mk88", 16, "input.re:20"),
      ("css-1scn5r4", 17, "input.re:21"),
      ("css-15c36tm", 18, "input.re:22"),
    ]
  ];
  
  CSS.make("css-3iknkx", []);
  CSS.make("css-13ctvpv", []);
  CSS.make("css-1kg5am7", []);
  CSS.make("css-fr24yt", []);
  CSS.make("css-yu9jll", []);
  CSS.make("css-123qs5g", []);
  CSS.make("css-zp62ei", []);
  CSS.make("css-34nmcy", []);
  CSS.make("css-ts7obr", []);
  CSS.make("css-1wtf38j", []);
  CSS.make("css-s7b2d9", []);
  CSS.make("css-1nz625a", []);
  CSS.make("css-1v1aypa", []);
  CSS.make("css-ru7ls5", []);
  CSS.make("css-1xkkcqa", []);
  CSS.make("css-1vp1m2u", []);
  
  CSS.make("css-v3mk88", []);
  CSS.make("css-1scn5r4", []);
  CSS.make("css-15c36tm", []);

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
  [@css ".css-1p8ukgp{empty-cells:show;}"];
  [@css ".css-1ioo2un{empty-cells:hide;}"];
  [@css ".css-5euzm9{field-sizing:content;}"];
  [@css ".css-uacubr{field-sizing:fixed;}"];
  [@css ".css-1thc8mu{interpolate-size:numeric-only;}"];
  [@css ".css-1pg0ynh{interpolate-size:allow-keywords;}"];
  [@css ".css-qmeta4{initial-letter:normal;}"];
  [@css ".css-4uoxgi{initial-letter:1.5;}"];
  [@css ".css-1b5h5fz{initial-letter:1.5 2;}"];
  [@css ".css-11k4v8z{initial-letter-align:auto;}"];
  [@css ".css-t6pm0m{initial-letter-align:alphabetic;}"];
  [@css ".css-xb8vno{initial-letter-align:hanging;}"];
  [@css ".css-6ttzcw{initial-letter-align:ideographic;}"];
  [@css ".css-1sdrhab{image-resolution:from-image;}"];
  [@css ".css-arcxpx{image-resolution:96dpi;}"];
  [@css ".css-me21e{image-resolution:2dppx;}"];
  [@css ".css-1lrqr4d{image-resolution:from-image snap;}"];
  [@css ".css-13e4euz{image-resolution:96dpi snap;}"];
  [@css.classes
    [
      ("css-1p8ukgp", 0, "input.re:2"),
      ("css-1ioo2un", 1, "input.re:3"),
      ("css-5euzm9", 2, "input.re:4"),
      ("css-uacubr", 3, "input.re:5"),
      ("css-1thc8mu", 4, "input.re:6"),
      ("css-1pg0ynh", 5, "input.re:7"),
      ("css-qmeta4", 6, "input.re:8"),
      ("css-4uoxgi", 7, "input.re:9"),
      ("css-1b5h5fz", 8, "input.re:10"),
      ("css-11k4v8z", 9, "input.re:11"),
      ("css-t6pm0m", 10, "input.re:12"),
      ("css-xb8vno", 11, "input.re:13"),
      ("css-6ttzcw", 12, "input.re:14"),
      ("css-1sdrhab", 13, "input.re:15"),
      ("css-arcxpx", 14, "input.re:16"),
      ("css-me21e", 15, "input.re:17"),
      ("css-1lrqr4d", 16, "input.re:18"),
      ("css-13e4euz", 17, "input.re:19"),
    ]
  ];
  
  CSS.make("css-1p8ukgp", []);
  CSS.make("css-1ioo2un", []);
  CSS.make("css-5euzm9", []);
  CSS.make("css-uacubr", []);
  CSS.make("css-1thc8mu", []);
  CSS.make("css-1pg0ynh", []);
  CSS.make("css-qmeta4", []);
  CSS.make("css-4uoxgi", []);
  CSS.make("css-1b5h5fz", []);
  CSS.make("css-11k4v8z", []);
  CSS.make("css-t6pm0m", []);
  CSS.make("css-xb8vno", []);
  CSS.make("css-6ttzcw", []);
  CSS.make("css-1sdrhab", []);
  CSS.make("css-arcxpx", []);
  CSS.make("css-me21e", []);
  CSS.make("css-1lrqr4d", []);
  CSS.make("css-13e4euz", []);

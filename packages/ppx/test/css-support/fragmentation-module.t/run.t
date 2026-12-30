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
  [@css ".css-nn00i{break-before:auto;}"];
  [@css ".css-1r979vy{break-before:avoid;}"];
  [@css ".css-10ddaar{break-before:avoid-page;}"];
  [@css ".css-16xlsnq{break-before:page;}"];
  [@css ".css-1klp1gi{break-before:left;}"];
  [@css ".css-508iqn{break-before:right;}"];
  [@css ".css-qmwqdt{break-before:recto;}"];
  [@css ".css-1l82t3f{break-before:verso;}"];
  [@css ".css-14g8loa{break-before:avoid-column;}"];
  [@css ".css-apgb1g{break-before:column;}"];
  [@css ".css-rx1fdi{break-before:avoid-region;}"];
  [@css ".css-6i0nw6{break-before:region;}"];
  [@css ".css-1sfj6ge{break-after:auto;}"];
  [@css ".css-1lc9pgj{break-after:avoid;}"];
  [@css ".css-r0r1l4{break-after:avoid-page;}"];
  [@css ".css-8mv23z{break-after:page;}"];
  [@css ".css-1llnz0v{break-after:left;}"];
  [@css ".css-1s2tpf7{break-after:right;}"];
  [@css ".css-977c3q{break-after:recto;}"];
  [@css ".css-axgx8p{break-after:verso;}"];
  [@css ".css-1mrtlg7{break-after:avoid-column;}"];
  [@css ".css-1a3vumy{break-after:column;}"];
  [@css ".css-mjbrrw{break-after:avoid-region;}"];
  [@css ".css-1rnuy1f{break-after:region;}"];
  [@css ".css-7mpw2f{break-inside:auto;}"];
  [@css ".css-fzlh9z{break-inside:avoid;}"];
  [@css ".css-rvwrda{break-inside:avoid-page;}"];
  [@css ".css-gei8in{break-inside:avoid-column;}"];
  [@css ".css-6trz8x{break-inside:avoid-region;}"];
  [@css
    ".css-ydjfwu{-webkit-box-decoration-break:slice;box-decoration-break:slice;}"
  ];
  [@css
    ".css-16d9rkh{-webkit-box-decoration-break:clone;box-decoration-break:clone;}"
  ];
  [@css ".css-1utze8a{orphans:1;}"];
  [@css ".css-6ihm0x{orphans:2;}"];
  [@css ".css-1ddi65z{widows:1;}"];
  [@css ".css-1jv2z7g{widows:2;}"];
  [@css.classes
    [
      ("css-nn00i", 0, "input.re:2"),
      ("css-1r979vy", 1, "input.re:3"),
      ("css-10ddaar", 2, "input.re:4"),
      ("css-16xlsnq", 3, "input.re:5"),
      ("css-1klp1gi", 4, "input.re:6"),
      ("css-508iqn", 5, "input.re:7"),
      ("css-qmwqdt", 6, "input.re:8"),
      ("css-1l82t3f", 7, "input.re:9"),
      ("css-14g8loa", 8, "input.re:10"),
      ("css-apgb1g", 9, "input.re:11"),
      ("css-rx1fdi", 10, "input.re:12"),
      ("css-6i0nw6", 11, "input.re:13"),
      ("css-1sfj6ge", 12, "input.re:14"),
      ("css-1lc9pgj", 13, "input.re:15"),
      ("css-r0r1l4", 14, "input.re:16"),
      ("css-8mv23z", 15, "input.re:17"),
      ("css-1llnz0v", 16, "input.re:18"),
      ("css-1s2tpf7", 17, "input.re:19"),
      ("css-977c3q", 18, "input.re:20"),
      ("css-axgx8p", 19, "input.re:21"),
      ("css-1mrtlg7", 20, "input.re:22"),
      ("css-1a3vumy", 21, "input.re:23"),
      ("css-mjbrrw", 22, "input.re:24"),
      ("css-1rnuy1f", 23, "input.re:25"),
      ("css-7mpw2f", 24, "input.re:26"),
      ("css-fzlh9z", 25, "input.re:27"),
      ("css-rvwrda", 26, "input.re:28"),
      ("css-gei8in", 27, "input.re:29"),
      ("css-6trz8x", 28, "input.re:30"),
      ("css-ydjfwu", 29, "input.re:31"),
      ("css-16d9rkh", 30, "input.re:32"),
      ("css-1utze8a", 31, "input.re:33"),
      ("css-6ihm0x", 32, "input.re:34"),
      ("css-1ddi65z", 33, "input.re:36"),
      ("css-1jv2z7g", 34, "input.re:37"),
    ]
  ];
  
  CSS.make("css-nn00i", []);
  CSS.make("css-1r979vy", []);
  CSS.make("css-10ddaar", []);
  CSS.make("css-16xlsnq", []);
  CSS.make("css-1klp1gi", []);
  CSS.make("css-508iqn", []);
  CSS.make("css-qmwqdt", []);
  CSS.make("css-1l82t3f", []);
  CSS.make("css-14g8loa", []);
  CSS.make("css-apgb1g", []);
  CSS.make("css-rx1fdi", []);
  CSS.make("css-6i0nw6", []);
  CSS.make("css-1sfj6ge", []);
  CSS.make("css-1lc9pgj", []);
  CSS.make("css-r0r1l4", []);
  CSS.make("css-8mv23z", []);
  CSS.make("css-1llnz0v", []);
  CSS.make("css-1s2tpf7", []);
  CSS.make("css-977c3q", []);
  CSS.make("css-axgx8p", []);
  CSS.make("css-1mrtlg7", []);
  CSS.make("css-1a3vumy", []);
  CSS.make("css-mjbrrw", []);
  CSS.make("css-1rnuy1f", []);
  CSS.make("css-7mpw2f", []);
  CSS.make("css-fzlh9z", []);
  CSS.make("css-rvwrda", []);
  CSS.make("css-gei8in", []);
  CSS.make("css-6trz8x", []);
  CSS.make("css-ydjfwu", []);
  CSS.make("css-16d9rkh", []);
  CSS.make("css-1utze8a", []);
  CSS.make("css-6ihm0x", []);
  
  CSS.make("css-1ddi65z", []);
  CSS.make("css-1jv2z7g", []);

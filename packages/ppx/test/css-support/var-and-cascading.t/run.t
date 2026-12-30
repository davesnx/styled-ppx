This test ensures the ppx generates the correct output for CSS var() and cascading keywords
If this test fails, the var() and cascading support is broken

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
  [@css ".css-efeti1{color:var(--primary-color);}"];
  [@css ".css-my6pt7{background-color:var(--bg-color);}"];
  [@css ".css-eo4cb2{margin:var(--spacing);}"];
  [@css ".css-ivgy4g{padding:var(--padding);}"];
  [@css ".css-1resp4s{font-size:var(--font-size);}"];
  [@css ".css-7lsmnm{width:var(--width);}"];
  [@css ".css-mvem6o{height:var(--height);}"];
  [@css ".css-d1k4m6{color:inherit;}"];
  [@css ".css-8enwd6{color:initial;}"];
  [@css ".css-12a9eut{color:unset;}"];
  [@css ".css-19e86cy{color:revert;}"];
  [@css ".css-ihmx6u{color:revert-layer;}"];
  [@css ".css-1easc23{display:inherit;}"];
  [@css ".css-vdmafp{display:initial;}"];
  [@css ".css-1brx6jg{display:unset;}"];
  [@css ".css-1skz5zk{display:revert;}"];
  [@css ".css-rr1tlt{display:revert-layer;}"];
  [@css ".css-1j29o22{margin:inherit;}"];
  [@css ".css-whswyy{margin:initial;}"];
  [@css ".css-1mh2bgc{margin:unset;}"];
  [@css ".css-1inhsi6{margin:revert;}"];
  [@css ".css-nm2mz9{margin:revert-layer;}"];
  [@css ".css-xj6nvq{-webkit-flex:inherit;-ms-flex:inherit;flex:inherit;}"];
  [@css ".css-19s2w64{-webkit-flex:initial;-ms-flex:initial;flex:initial;}"];
  [@css ".css-1eezbss{-webkit-flex:unset;-ms-flex:unset;flex:unset;}"];
  [@css ".css-kxclzj{-webkit-flex:revert;-ms-flex:revert;flex:revert;}"];
  [@css
    ".css-bc6k60{-webkit-flex:revert-layer;-ms-flex:revert-layer;flex:revert-layer;}"
  ];
  [@css ".css-1djyzil{font-size:inherit;}"];
  [@css ".css-1bkdrlc{font-size:initial;}"];
  [@css ".css-d8swtx{font-size:unset;}"];
  [@css ".css-kniqu4{font-size:revert;}"];
  [@css ".css-16w2cjg{font-size:revert-layer;}"];
  [@css.classes
    [
      ("css-efeti1", 0, "input.re:2"),
      ("css-my6pt7", 1, "input.re:3"),
      ("css-eo4cb2", 2, "input.re:4"),
      ("css-ivgy4g", 3, "input.re:5"),
      ("css-1resp4s", 4, "input.re:6"),
      ("css-7lsmnm", 5, "input.re:7"),
      ("css-mvem6o", 6, "input.re:8"),
      ("css-d1k4m6", 7, "input.re:11"),
      ("css-8enwd6", 8, "input.re:12"),
      ("css-12a9eut", 9, "input.re:13"),
      ("css-19e86cy", 10, "input.re:14"),
      ("css-ihmx6u", 11, "input.re:15"),
      ("css-1easc23", 12, "input.re:17"),
      ("css-vdmafp", 13, "input.re:18"),
      ("css-1brx6jg", 14, "input.re:19"),
      ("css-1skz5zk", 15, "input.re:20"),
      ("css-rr1tlt", 16, "input.re:21"),
      ("css-1j29o22", 17, "input.re:23"),
      ("css-whswyy", 18, "input.re:24"),
      ("css-1mh2bgc", 19, "input.re:25"),
      ("css-1inhsi6", 20, "input.re:26"),
      ("css-nm2mz9", 21, "input.re:27"),
      ("css-xj6nvq", 22, "input.re:29"),
      ("css-19s2w64", 23, "input.re:30"),
      ("css-1eezbss", 24, "input.re:31"),
      ("css-kxclzj", 25, "input.re:32"),
      ("css-bc6k60", 26, "input.re:33"),
      ("css-1djyzil", 27, "input.re:35"),
      ("css-1bkdrlc", 28, "input.re:36"),
      ("css-d8swtx", 29, "input.re:37"),
      ("css-kniqu4", 30, "input.re:38"),
      ("css-16w2cjg", 31, "input.re:39"),
    ]
  ];
  
  CSS.make("css-efeti1", []);
  CSS.make("css-my6pt7", []);
  CSS.make("css-eo4cb2", []);
  CSS.make("css-ivgy4g", []);
  CSS.make("css-1resp4s", []);
  CSS.make("css-7lsmnm", []);
  CSS.make("css-mvem6o", []);
  
  CSS.make("css-d1k4m6", []);
  CSS.make("css-8enwd6", []);
  CSS.make("css-12a9eut", []);
  CSS.make("css-19e86cy", []);
  CSS.make("css-ihmx6u", []);
  
  CSS.make("css-1easc23", []);
  CSS.make("css-vdmafp", []);
  CSS.make("css-1brx6jg", []);
  CSS.make("css-1skz5zk", []);
  CSS.make("css-rr1tlt", []);
  
  CSS.make("css-1j29o22", []);
  CSS.make("css-whswyy", []);
  CSS.make("css-1mh2bgc", []);
  CSS.make("css-1inhsi6", []);
  CSS.make("css-nm2mz9", []);
  
  CSS.make("css-xj6nvq", []);
  CSS.make("css-19s2w64", []);
  CSS.make("css-1eezbss", []);
  CSS.make("css-kxclzj", []);
  CSS.make("css-bc6k60", []);
  
  CSS.make("css-1djyzil", []);
  CSS.make("css-1bkdrlc", []);
  CSS.make("css-d8swtx", []);
  CSS.make("css-kniqu4", []);
  CSS.make("css-16w2cjg", []);

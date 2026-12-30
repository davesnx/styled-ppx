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
  [@css "@property --1jagqsn_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --1jagqsn_2{syntax:\"*\";inherits:false;}"];
  [@css "@property --1jagqsn_3{syntax:\"*\";inherits:false;}"];
  [@css ".css-1nwb8eh{-webkit-filter:none;filter:none;}"];
  [@css ".css-13f2na2{-webkit-filter:url(\"#id\");filter:url(\"#id\");}"];
  [@css
    ".css-1b1dhk9{-webkit-filter:url(\"image.svg#id\");filter:url(\"image.svg#id\");}"
  ];
  [@css ".css-1tbc9yt{-webkit-filter:blur(5px);filter:blur(5px);}"];
  [@css ".css-1dri79a{-webkit-filter:brightness(0.5);filter:brightness(0.5);}"];
  [@css ".css-4d4d0a{-webkit-filter:contrast(150%);filter:contrast(150%);}"];
  [@css
    ".css-1ty0g2m{-webkit-filter:drop-shadow(5px 5px 10px);filter:drop-shadow(5px 5px 10px);}"
  ];
  [@css
    ".css-n9m7i{-webkit-filter:drop-shadow(15px 15px 15px #123);filter:drop-shadow(15px 15px 15px #123);}"
  ];
  [@css ".css-1tkdvga{-webkit-filter:grayscale(50%);filter:grayscale(50%);}"];
  [@css
    ".css-wtf3rj{-webkit-filter:hue-rotate(50deg);filter:hue-rotate(50deg);}"
  ];
  [@css ".css-1mh65dq{-webkit-filter:invert(50%);filter:invert(50%);}"];
  [@css ".css-1t6m1vf{-webkit-filter:opacity(50%);filter:opacity(50%);}"];
  [@css ".css-uriowu{-webkit-filter:sepia(50%);filter:sepia(50%);}"];
  [@css ".css-1w2d6gx{-webkit-filter:saturate(150%);filter:saturate(150%);}"];
  [@css
    ".css-1kaes6k{-webkit-filter:grayscale(100%) sepia(100%);filter:grayscale(100%) sepia(100%);}"
  ];
  [@css
    ".css-1npvki3{-webkit-filter:drop-shadow(0 8px 32px rgba(0, 0, 0, 0.03));filter:drop-shadow(0 8px 32px rgba(0, 0, 0, 0.03));}"
  ];
  [@css
    ".css-1v98ubh{-webkit-filter:drop-shadow(0 1px 0 var(--1jagqsn_1)) drop-shadow(0 1px 0 var(--1jagqsn_2)) drop-shadow(0 1px 0 var(--1jagqsn_3)) drop-shadow(0 32px 48px rgba(0, 0, 0, 0.075)) drop-shadow(0 8px 32px rgba(0, 0, 0, 0.03));filter:drop-shadow(0 1px 0 var(--1jagqsn_1)) drop-shadow(0 1px 0 var(--1jagqsn_2)) drop-shadow(0 1px 0 var(--1jagqsn_3)) drop-shadow(0 32px 48px rgba(0, 0, 0, 0.075)) drop-shadow(0 8px 32px rgba(0, 0, 0, 0.03));}"
  ];
  [@css ".css-1mf44h2{-webkit-backdrop-filter:none;backdrop-filter:none;}"];
  [@css
    ".css-zilbai{-webkit-backdrop-filter:url(\"#id\");backdrop-filter:url(\"#id\");}"
  ];
  [@css
    ".css-1bk94ds{-webkit-backdrop-filter:url(\"image.svg#id\");backdrop-filter:url(\"image.svg#id\");}"
  ];
  [@css
    ".css-14shpnc{-webkit-backdrop-filter:blur(5px);backdrop-filter:blur(5px);}"
  ];
  [@css
    ".css-1kioiol{-webkit-backdrop-filter:brightness(0.5);backdrop-filter:brightness(0.5);}"
  ];
  [@css
    ".css-10qyyib{-webkit-backdrop-filter:contrast(150%);backdrop-filter:contrast(150%);}"
  ];
  [@css
    ".css-6mdbc6{-webkit-backdrop-filter:drop-shadow(15px 15px 15px rgba(0, 0, 0, 1));backdrop-filter:drop-shadow(15px 15px 15px rgba(0, 0, 0, 1));}"
  ];
  [@css
    ".css-zhyep4{-webkit-backdrop-filter:grayscale(50%);backdrop-filter:grayscale(50%);}"
  ];
  [@css
    ".css-1id6ioy{-webkit-backdrop-filter:hue-rotate(50deg);backdrop-filter:hue-rotate(50deg);}"
  ];
  [@css
    ".css-15kjsoq{-webkit-backdrop-filter:invert(50%);backdrop-filter:invert(50%);}"
  ];
  [@css
    ".css-k4q14d{-webkit-backdrop-filter:opacity(50%);backdrop-filter:opacity(50%);}"
  ];
  [@css
    ".css-13vh4d0{-webkit-backdrop-filter:sepia(50%);backdrop-filter:sepia(50%);}"
  ];
  [@css
    ".css-1tirfi6{-webkit-backdrop-filter:saturate(150%);backdrop-filter:saturate(150%);}"
  ];
  [@css
    ".css-15j1vwu{-webkit-backdrop-filter:grayscale(100%) sepia(100%);backdrop-filter:grayscale(100%) sepia(100%);}"
  ];
  [@css.classes
    [
      ("css-1nwb8eh", 3, "input.re:4"),
      ("css-13f2na2", 4, "input.re:5"),
      ("css-1b1dhk9", 5, "input.re:6"),
      ("css-1tbc9yt", 6, "input.re:7"),
      ("css-1dri79a", 7, "input.re:8"),
      ("css-4d4d0a", 8, "input.re:9"),
      ("css-1ty0g2m", 9, "input.re:14"),
      ("css-n9m7i", 10, "input.re:16"),
      ("css-1tkdvga", 11, "input.re:17"),
      ("css-wtf3rj", 12, "input.re:18"),
      ("css-1mh65dq", 13, "input.re:19"),
      ("css-1t6m1vf", 14, "input.re:20"),
      ("css-uriowu", 15, "input.re:21"),
      ("css-1w2d6gx", 16, "input.re:22"),
      ("css-1kaes6k", 17, "input.re:23"),
      ("css-1npvki3", 18, "input.re:24"),
      ("css-1v98ubh", 19, "input.re:27"),
      ("css-1mf44h2", 20, "input.re:36"),
      ("css-zilbai", 21, "input.re:37"),
      ("css-1bk94ds", 22, "input.re:38"),
      ("css-14shpnc", 23, "input.re:39"),
      ("css-1kioiol", 24, "input.re:40"),
      ("css-10qyyib", 25, "input.re:41"),
      ("css-6mdbc6", 26, "input.re:42"),
      ("css-zhyep4", 27, "input.re:43"),
      ("css-1id6ioy", 28, "input.re:44"),
      ("css-15kjsoq", 29, "input.re:45"),
      ("css-k4q14d", 30, "input.re:46"),
      ("css-13vh4d0", 31, "input.re:47"),
      ("css-1tirfi6", 32, "input.re:48"),
      ("css-15j1vwu", 33, "input.re:49"),
    ]
  ];
  let color = CSS.hex("333");
  
  CSS.make("css-1nwb8eh", []);
  CSS.make("css-13f2na2", []);
  CSS.make("css-1b1dhk9", []);
  CSS.make("css-1tbc9yt", []);
  CSS.make("css-1dri79a", []);
  CSS.make("css-4d4d0a", []);
  
  CSS.make("css-1ty0g2m", []);
  
  CSS.make("css-n9m7i", []);
  CSS.make("css-1tkdvga", []);
  CSS.make("css-wtf3rj", []);
  CSS.make("css-1mh65dq", []);
  CSS.make("css-1t6m1vf", []);
  CSS.make("css-uriowu", []);
  CSS.make("css-1w2d6gx", []);
  CSS.make("css-1kaes6k", []);
  CSS.make("css-1npvki3", []);
  CSS.make(
    "css-1v98ubh",
    [
      ("--1jagqsn_1", CSS.Types.Color.toString(color)),
      ("--1jagqsn_2", CSS.Types.Color.toString(color)),
      ("--1jagqsn_3", CSS.Types.Color.toString(color)),
    ],
  );
  
  CSS.make("css-1mf44h2", []);
  CSS.make("css-zilbai", []);
  CSS.make("css-1bk94ds", []);
  CSS.make("css-14shpnc", []);
  CSS.make("css-1kioiol", []);
  CSS.make("css-10qyyib", []);
  CSS.make("css-6mdbc6", []);
  CSS.make("css-zhyep4", []);
  CSS.make("css-1id6ioy", []);
  CSS.make("css-15kjsoq", []);
  CSS.make("css-k4q14d", []);
  CSS.make("css-13vh4d0", []);
  CSS.make("css-1tirfi6", []);
  CSS.make("css-15j1vwu", []);

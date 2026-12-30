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
  [@css ".css-1feoy5n{box-sizing:border-box;}"];
  [@css ".css-1iov09s{box-sizing:content-box;}"];
  [@css ".css-1nud9nb{outline-style:auto;}"];
  [@css ".css-1txiva9{outline-style:none;}"];
  [@css ".css-1mgo7hq{outline-style:dotted;}"];
  [@css ".css-1vent9t{outline-style:dashed;}"];
  [@css ".css-1afd4k7{outline-style:solid;}"];
  [@css ".css-1tcp10k{outline-style:double;}"];
  [@css ".css-1tqmq4s{outline-style:groove;}"];
  [@css ".css-1pb80kg{outline-style:ridge;}"];
  [@css ".css-1mpx3bx{outline-style:inset;}"];
  [@css ".css-7y3ka{outline-style:outset;}"];
  [@css ".css-10ygkz8{outline-offset:-5px;}"];
  [@css ".css-11kp62k{outline-offset:0;}"];
  [@css ".css-kxnp5q{outline-offset:5px;}"];
  [@css ".css-1dgh5wz{resize:none;}"];
  [@css ".css-1qkkja6{resize:both;}"];
  [@css ".css-1br63sj{resize:horizontal;}"];
  [@css ".css-16ptarh{resize:vertical;}"];
  [@css ".css-i7xeao{text-overflow:clip;}"];
  [@css ".css-1xfec3v{text-overflow:ellipsis;}"];
  [@css ".css-2ccz8s{cursor:default;}"];
  [@css ".css-tv1im{cursor:none;}"];
  [@css ".css-13ig7ug{cursor:context-menu;}"];
  [@css ".css-15wj2ca{cursor:cell;}"];
  [@css ".css-1fjmstb{cursor:vertical-text;}"];
  [@css ".css-183gsi3{cursor:alias;}"];
  [@css ".css-x8p7vl{cursor:copy;}"];
  [@css ".css-1rbhbxz{cursor:no-drop;}"];
  [@css ".css-46uwec{cursor:not-allowed;}"];
  [@css ".css-1u1ksmx{cursor:-webkit-grab;cursor:grab;}"];
  [@css ".css-1mvsvs0{cursor:-webkit-grabbing;cursor:grabbing;}"];
  [@css ".css-5bxfum{cursor:ew-resize;}"];
  [@css ".css-q1iwrb{cursor:ns-resize;}"];
  [@css ".css-11uvko9{cursor:nesw-resize;}"];
  [@css ".css-6tfszs{cursor:nwse-resize;}"];
  [@css ".css-5qu6se{cursor:col-resize;}"];
  [@css ".css-1x31kk3{cursor:row-resize;}"];
  [@css ".css-s0ykpv{cursor:all-scroll;}"];
  [@css ".css-14ofv2w{cursor:zoom-in;}"];
  [@css ".css-1y4294i{cursor:zoom-out;}"];
  [@css ".css-ryg3fr{caret-color:auto;}"];
  [@css ".css-18p4svj{caret-color:green;}"];
  [@css
    ".css-u3dpzs{-webkit-appearance:auto;-moz-appearance:auto;-ms-appearance:auto;appearance:auto;}"
  ];
  [@css
    ".css-1n25g6x{-webkit-appearance:none;-moz-appearance:none;-ms-appearance:none;appearance:none;}"
  ];
  [@css ".css-5qdafb{text-overflow:\"foo\";}"];
  [@css ".css-u1zayh{text-overflow:clip clip;}"];
  [@css ".css-1i8om0p{text-overflow:ellipsis clip;}"];
  [@css ".css-1qctt6k{text-overflow:\"foo\" clip;}"];
  [@css ".css-15y08nt{text-overflow:clip ellipsis;}"];
  [@css ".css-1cf58e1{text-overflow:ellipsis ellipsis;}"];
  [@css ".css-1r4h5hz{text-overflow:\"foo\" ellipsis;}"];
  [@css ".css-1daqk05{text-overflow:clip \"foo\";}"];
  [@css ".css-jzyof3{text-overflow:ellipsis \"foo\";}"];
  [@css ".css-1apcjse{text-overflow:\"foo\" \"foo\";}"];
  [@css
    ".css-55d64s{-webkit-user-select:auto;-moz-user-select:auto;-ms-user-select:auto;user-select:auto;}"
  ];
  [@css
    ".css-1wssyi4{-webkit-user-select:text;-moz-user-select:text;-ms-user-select:text;user-select:text;}"
  ];
  [@css
    ".css-13ib2ow{-webkit-user-select:none;-moz-user-select:none;-ms-user-select:none;user-select:none;}"
  ];
  [@css
    ".css-1fe2u2w{-webkit-user-select:contain;-moz-user-select:contain;-ms-user-select:contain;user-select:contain;}"
  ];
  [@css
    ".css-co0r8j{-webkit-user-select:all;-moz-user-select:all;-ms-user-select:all;user-select:all;}"
  ];
  [@css.classes
    [
      ("css-1feoy5n", 0, "input.re:2"),
      ("css-1iov09s", 1, "input.re:3"),
      ("css-1nud9nb", 2, "input.re:4"),
      ("css-1txiva9", 3, "input.re:5"),
      ("css-1mgo7hq", 4, "input.re:6"),
      ("css-1vent9t", 5, "input.re:7"),
      ("css-1afd4k7", 6, "input.re:8"),
      ("css-1tcp10k", 7, "input.re:9"),
      ("css-1tqmq4s", 8, "input.re:10"),
      ("css-1pb80kg", 9, "input.re:11"),
      ("css-1mpx3bx", 10, "input.re:12"),
      ("css-7y3ka", 11, "input.re:13"),
      ("css-10ygkz8", 12, "input.re:14"),
      ("css-11kp62k", 13, "input.re:15"),
      ("css-kxnp5q", 14, "input.re:16"),
      ("css-1dgh5wz", 15, "input.re:17"),
      ("css-1qkkja6", 16, "input.re:18"),
      ("css-1br63sj", 17, "input.re:19"),
      ("css-16ptarh", 18, "input.re:20"),
      ("css-i7xeao", 19, "input.re:21"),
      ("css-1xfec3v", 20, "input.re:22"),
      ("css-2ccz8s", 21, "input.re:24"),
      ("css-tv1im", 22, "input.re:25"),
      ("css-13ig7ug", 23, "input.re:26"),
      ("css-15wj2ca", 24, "input.re:27"),
      ("css-1fjmstb", 25, "input.re:28"),
      ("css-183gsi3", 26, "input.re:29"),
      ("css-x8p7vl", 27, "input.re:30"),
      ("css-1rbhbxz", 28, "input.re:31"),
      ("css-46uwec", 29, "input.re:32"),
      ("css-1u1ksmx", 30, "input.re:33"),
      ("css-1mvsvs0", 31, "input.re:34"),
      ("css-5bxfum", 32, "input.re:35"),
      ("css-q1iwrb", 33, "input.re:36"),
      ("css-11uvko9", 34, "input.re:37"),
      ("css-6tfszs", 35, "input.re:38"),
      ("css-5qu6se", 36, "input.re:39"),
      ("css-1x31kk3", 37, "input.re:40"),
      ("css-s0ykpv", 38, "input.re:41"),
      ("css-14ofv2w", 39, "input.re:42"),
      ("css-1y4294i", 40, "input.re:43"),
      ("css-ryg3fr", 41, "input.re:44"),
      ("css-18p4svj", 42, "input.re:45"),
      ("css-u3dpzs", 43, "input.re:48"),
      ("css-1n25g6x", 44, "input.re:49"),
      ("css-5qdafb", 45, "input.re:63"),
      ("css-u1zayh", 46, "input.re:64"),
      ("css-1i8om0p", 47, "input.re:65"),
      ("css-1qctt6k", 48, "input.re:69"),
      ("css-15y08nt", 49, "input.re:70"),
      ("css-1cf58e1", 50, "input.re:71"),
      ("css-1r4h5hz", 51, "input.re:75"),
      ("css-1daqk05", 52, "input.re:94"),
      ("css-jzyof3", 53, "input.re:95"),
      ("css-1apcjse", 54, "input.re:99"),
      ("css-55d64s", 55, "input.re:100"),
      ("css-1wssyi4", 56, "input.re:101"),
      ("css-13ib2ow", 57, "input.re:102"),
      ("css-1fe2u2w", 58, "input.re:103"),
      ("css-co0r8j", 59, "input.re:104"),
    ]
  ];
  
  CSS.make("css-1feoy5n", []);
  CSS.make("css-1iov09s", []);
  CSS.make("css-1nud9nb", []);
  CSS.make("css-1txiva9", []);
  CSS.make("css-1mgo7hq", []);
  CSS.make("css-1vent9t", []);
  CSS.make("css-1afd4k7", []);
  CSS.make("css-1tcp10k", []);
  CSS.make("css-1tqmq4s", []);
  CSS.make("css-1pb80kg", []);
  CSS.make("css-1mpx3bx", []);
  CSS.make("css-7y3ka", []);
  CSS.make("css-10ygkz8", []);
  CSS.make("css-11kp62k", []);
  CSS.make("css-kxnp5q", []);
  CSS.make("css-1dgh5wz", []);
  CSS.make("css-1qkkja6", []);
  CSS.make("css-1br63sj", []);
  CSS.make("css-16ptarh", []);
  CSS.make("css-i7xeao", []);
  CSS.make("css-1xfec3v", []);
  
  CSS.make("css-2ccz8s", []);
  CSS.make("css-tv1im", []);
  CSS.make("css-13ig7ug", []);
  CSS.make("css-15wj2ca", []);
  CSS.make("css-1fjmstb", []);
  CSS.make("css-183gsi3", []);
  CSS.make("css-x8p7vl", []);
  CSS.make("css-1rbhbxz", []);
  CSS.make("css-46uwec", []);
  CSS.make("css-1u1ksmx", []);
  CSS.make("css-1mvsvs0", []);
  CSS.make("css-5bxfum", []);
  CSS.make("css-q1iwrb", []);
  CSS.make("css-11uvko9", []);
  CSS.make("css-6tfszs", []);
  CSS.make("css-5qu6se", []);
  CSS.make("css-1x31kk3", []);
  CSS.make("css-s0ykpv", []);
  CSS.make("css-14ofv2w", []);
  CSS.make("css-1y4294i", []);
  CSS.make("css-ryg3fr", []);
  CSS.make("css-18p4svj", []);
  
  CSS.make("css-u3dpzs", []);
  CSS.make("css-1n25g6x", []);
  
  CSS.make("css-i7xeao", []);
  CSS.make("css-1xfec3v", []);
  
  CSS.make("css-5qdafb", []);
  CSS.make("css-u1zayh", []);
  CSS.make("css-1i8om0p", []);
  
  CSS.make("css-1qctt6k", []);
  CSS.make("css-15y08nt", []);
  CSS.make("css-1cf58e1", []);
  
  CSS.make("css-1r4h5hz", []);
  
  CSS.make("css-1daqk05", []);
  CSS.make("css-jzyof3", []);
  
  CSS.make("css-1apcjse", []);
  CSS.make("css-55d64s", []);
  CSS.make("css-1wssyi4", []);
  CSS.make("css-13ib2ow", []);
  CSS.make("css-1fe2u2w", []);
  CSS.make("css-co0r8j", []);

  $ dune build

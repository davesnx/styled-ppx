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
  [@css "@property --1uik0ex{syntax:\"*\";inherits:false;}"];
  [@css "@property --sebrwj{syntax:\"*\";inherits:false;}"];
  [@css ".css-8xmkv6{display:grid;}"];
  [@css ".css-1romcf0{display:inline-grid;}"];
  [@css ".css-14wtm4i{grid-template-columns:none;}"];
  [@css ".css-1kbru3s{grid-template-columns:auto;}"];
  [@css ".css-1e5v4c0{grid-template-columns:100px;}"];
  [@css ".css-1pmnu2{grid-template-columns:1fr;}"];
  [@css ".css-1hzrwiq{grid-template-columns:100px 1fr auto;}"];
  [@css ".css-1dkb3hq{grid-template-columns:repeat(2, 100px 1fr);}"];
  [@css
    ".css-1rwmryj{grid-template-columns:repeat(4, 10px [col-start] 250px [col-end]) 10px;}"
  ];
  [@css
    ".css-1wis5x{grid-template-columns:100px 1fr max-content minmax(min-content, 1fr);}"
  ];
  [@css
    ".css-1uvp3oe{grid-template-columns:repeat(auto-fill, minmax(25ch, 1fr));}"
  ];
  [@css ".css-fknp5t{grid-template-columns:10px [col-start] 250px [col-end];}"];
  [@css
    ".css-12s8nh7{grid-template-columns:[first nav-start] 150px [main-start] 1fr [last];}"
  ];
  [@css
    ".css-1bqeeto{grid-template-columns:10px [col-start] 250px [col-end] 10px [col-start] 250px [col-end] 10px;}"
  ];
  [@css
    ".css-kbr5uc{grid-template-columns:[a] auto [b] minmax(min-content, 1fr) [b c d] repeat(2, [e] 40px) repeat(5, auto);}"
  ];
  [@css
    ".css-1444iqf{grid-template-columns:200px repeat(auto-fill, 100px) 300px;}"
  ];
  [@css
    ".css-135zij3{grid-template-columns:minmax(100px, max-content) repeat(auto-fill, 200px) 20%;}"
  ];
  [@css
    ".css-ju70qx{grid-template-columns:[linename1] 100px [linename2] repeat(auto-fit, [linename3 linename4] 300px) 100px;}"
  ];
  [@css
    ".css-7d441r{grid-template-columns:[linename1 linename2] 100px repeat(auto-fit, [linename1] 300px) [linename3];}"
  ];
  [@css ".css-1q0l9t7{grid-template-columns:var(--1uik0ex);}"];
  [@css ".css-lery5o{grid-template-rows:none;}"];
  [@css ".css-1gtwuf8{grid-template-rows:auto;}"];
  [@css ".css-lfoij4{grid-template-rows:100px;}"];
  [@css ".css-xigb87{grid-template-rows:1fr;}"];
  [@css ".css-11p358g{grid-template-rows:100px 1fr auto;}"];
  [@css ".css-ejnmq4{grid-template-rows:repeat(2, 100px 1fr);}"];
  [@css
    ".css-13fgors{grid-template-rows:100px 1fr max-content minmax(min-content, 1fr);}"
  ];
  [@css ".css-160zami{grid-template-rows:10px [row-start] 250px [row-end];}"];
  [@css
    ".css-10dsym2{grid-template-rows:[first header-start] 50px [main-start] 1fr [footer-start] 50px [last];}"
  ];
  [@css ".css-plqe3z{grid-template-areas:none;}"];
  [@css ".css-11mknvs{grid-template-areas:\"articles\";}"];
  [@css ".css-vxk5x0{grid-template-areas:\"head head\";}"];
  [@css
    ".css-j718xk{grid-template-areas:\"head head\" \"nav main\" \"foot ....\";}"
  ];
  [@css ".css-1d356qw{grid-template:none;}"];
  [@css ".css-1w0mxr1{grid-template:auto 1fr auto / auto 1fr;}"];
  [@css
    ".css-x0l4kk{grid-template:[header-top] \"a   a   a\" [header-bottom] [main-top] \"b   b   b\" 1fr [main-bottom] / auto 1fr auto;}"
  ];
  [@css ".css-1bjot9y{grid-auto-columns:auto;}"];
  [@css ".css-1f3cz2m{grid-auto-columns:1fr;}"];
  [@css ".css-1u2kapf{grid-auto-columns:100px;}"];
  [@css ".css-b0qsrj{grid-auto-columns:max-content;}"];
  [@css ".css-7feqqf{grid-auto-columns:minmax(min-content, 1fr);}"];
  [@css ".css-eaaukr{grid-auto-columns:min-content max-content auto;}"];
  [@css ".css-tnt9gq{grid-auto-columns:100px 150px 390px;}"];
  [@css
    ".css-1ryd9yy{grid-auto-columns:100px minmax(100px, auto) 10% 0.5fr fit-content(400px);}"
  ];
  [@css ".css-12x3u8n{grid-auto-rows:auto;}"];
  [@css ".css-170q08v{grid-auto-rows:1fr;}"];
  [@css ".css-1nbvhf1{grid-auto-rows:100px;}"];
  [@css ".css-14wrpf5{grid-auto-rows:100px 30%;}"];
  [@css ".css-1vm7oqo{grid-auto-rows:100px 30% 1em;}"];
  [@css ".css-1fxwsue{grid-auto-rows:min-content;}"];
  [@css ".css-1i0glnb{grid-auto-rows:minmax(min-content, 1fr);}"];
  [@css ".css-xcj22x{grid-auto-rows:min-content max-content auto;}"];
  [@css
    ".css-1iro9f8{grid-auto-rows:100px minmax(100px, auto) 10% 0.5fr fit-content(400px);}"
  ];
  [@css ".css-1yudxdb{grid-auto-flow:row;}"];
  [@css ".css-1jzxghv{grid-auto-flow:column;}"];
  [@css ".css-1alcbly{grid-auto-flow:row dense;}"];
  [@css ".css-1fco25a{grid-auto-flow:column dense;}"];
  [@css ".css-14xkw64{grid:auto-flow 1fr / 100px;}"];
  [@css ".css-r8ytip{grid:none / auto-flow 1fr;}"];
  [@css ".css-fp221c{grid:auto-flow / auto 1fr;}"];
  [@css ".css-jzawyz{grid:repeat(auto-fill, 5em) / auto-flow 1fr;}"];
  [@css ".css-11hkl73{grid:auto-flow 1fr / repeat(auto-fill, 5em);}"];
  [@css
    ".css-2hp12q{grid:\"H    H \" \"A    B \" \"F    F \" 30px / auto 1fr;}"
  ];
  [@css ".css-z90s60{grid-row-start:auto;}"];
  [@css ".css-1supb7t{grid-row-start:4;}"];
  [@css ".css-16bvfmb{grid-row-start:C;}"];
  [@css ".css-gte2mz{grid-row-start:C 2;}"];
  [@css ".css-141cicm{grid-row-start:span C;}"];
  [@css ".css-jmb1gv{grid-row-start:span 1;}"];
  [@css ".css-176any9{grid-column-start:auto;}"];
  [@css ".css-hepfx{grid-column-start:4;}"];
  [@css ".css-m8dy4y{grid-column-start:C;}"];
  [@css ".css-1fjbi9o{grid-column-start:C 2;}"];
  [@css ".css-2e1dvw{grid-column-start:span C;}"];
  [@css ".css-x55s1{grid-column-start:span 1;}"];
  [@css ".css-2411h4{grid-row-end:auto;}"];
  [@css ".css-1je34qp{grid-row-end:4;}"];
  [@css ".css-vpuk0k{grid-row-end:C;}"];
  [@css ".css-qxyez9{grid-row-end:C 2;}"];
  [@css ".css-x2a3bs{grid-row-end:span C;}"];
  [@css ".css-1rm6oxr{grid-row-end:span 1;}"];
  [@css ".css-ps1o8r{grid-column-end:auto;}"];
  [@css ".css-y75nk3{grid-column-end:4;}"];
  [@css ".css-1yk1z6z{grid-column-end:C;}"];
  [@css ".css-1y8376c{grid-column-end:C 2;}"];
  [@css ".css-14lm4a7{grid-column-end:span C;}"];
  [@css ".css-kd82ie{grid-column-end:span 1;}"];
  [@css ".css-1poynfu{-ms-grid-column:auto;grid-column:auto;}"];
  [@css ".css-y1btrp{-ms-grid-column:1;grid-column:1;}"];
  [@css ".css-ep4nwy{-ms-grid-column:-1;grid-column:-1;}"];
  [@css ".css-1if9icv{-ms-grid-column:1 / 1;grid-column:1 / 1;}"];
  [@css ".css-m9p7nf{-ms-grid-column:1 / -1;grid-column:1 / -1;}"];
  [@css ".css-1oq80y4{-ms-grid-column:auto / auto;grid-column:auto / auto;}"];
  [@css ".css-itpan5{-ms-grid-column:2 / span 2;grid-column:2 / span 2;}"];
  [@css ".css-jqpf31{-ms-grid-row:auto;grid-row:auto;}"];
  [@css ".css-inl7hb{-ms-grid-row:1;grid-row:1;}"];
  [@css ".css-qbyi9e{-ms-grid-row:-1;grid-row:-1;}"];
  [@css ".css-11wnncw{-ms-grid-row:1 / 1;grid-row:1 / 1;}"];
  [@css ".css-71gv81{-ms-grid-row:1 / -1;grid-row:1 / -1;}"];
  [@css ".css-1yvqrag{-ms-grid-row:auto / auto;grid-row:auto / auto;}"];
  [@css ".css-1ndcuuw{-ms-grid-row:2 / span 2;grid-row:2 / span 2;}"];
  [@css ".css-1iaeqia{grid-area:1 / 1;}"];
  [@css ".css-1mlk3ov{grid-area:var(--sebrwj);}"];
  [@css ".css-1x3y5pv{grid-area:1 / span 1;}"];
  [@css ".css-rqdvk{grid-area:span 1 / 10 / -1;}"];
  [@css ".css-weyokn{grid-column-gap:0;}"];
  [@css ".css-1tredh8{grid-column-gap:1em;}"];
  [@css ".css-1bxhscq{grid-row-gap:0;}"];
  [@css ".css-rd514w{grid-row-gap:1em;}"];
  [@css ".css-2ms8u1{grid-gap:0 0;}"];
  [@css ".css-1jw9a4j{grid-gap:0 1em;}"];
  [@css ".css-1acry4z{grid-gap:1em;}"];
  [@css ".css-1p0jvar{grid-gap:1em 1em;}"];
  [@css ".css-1l1is4r{grid-template-columns:subgrid;}"];
  [@css ".css-12wrp89{grid-template-columns:subgrid [sub-a];}"];
  [@css ".css-1qxch57{grid-template-columns:subgrid [sub-a] [sub-b];}"];
  [@css ".css-1ba9526{grid-template-columns:subgrid repeat(1, [sub-a]);}"];
  [@css
    ".css-1mwp905{grid-template-columns:subgrid repeat(2, [sub-a] [sub-b]) [sub-c];}"
  ];
  [@css
    ".css-1q7f39r{grid-template-columns:subgrid repeat(auto-fill, [sub-a] [sub-b]);}"
  ];
  [@css
    ".css-oay3ez{grid-template-columns:subgrid [sub-a] repeat(auto-fill, [sub-b] [sub-c] [sub-d]) [sub-e] repeat(1, [sub-g]);}"
  ];
  [@css ".css-1wdsqio{grid-template-rows:subgrid;}"];
  [@css ".css-1n9g24v{grid-template-rows:subgrid [sub-a];}"];
  [@css ".css-u79qsb{grid-template-rows:subgrid [sub-a] [sub-b];}"];
  [@css ".css-1d2hbiy{grid-template-rows:subgrid repeat(1, [sub-a]);}"];
  [@css
    ".css-obzgud{grid-template-rows:subgrid repeat(2, [sub-a] [sub-b]) [sub-c];}"
  ];
  [@css
    ".css-1bi5ntb{grid-template-rows:subgrid repeat(auto-fill, [sub-a] [sub-b]);}"
  ];
  [@css
    ".css-1lp8669{grid-template-rows:subgrid [sub-a] repeat(auto-fill, [sub-b] [sub-c] [sub-d]) [sub-e] repeat(1, [sub-g]);}"
  ];
  [@css ".css-15kb9oe{grid-template-columns:masonry;}"];
  [@css ".css-17h8x4{grid-template-rows:masonry;}"];
  [@css ".css-1h8zjpk{masonry-auto-flow:pack;}"];
  [@css ".css-1ysq6c3{masonry-auto-flow:next;}"];
  [@css ".css-17p1jjo{masonry-auto-flow:definite-first;}"];
  [@css ".css-195alvt{masonry-auto-flow:ordered;}"];
  [@css ".css-1vwe0ce{masonry-auto-flow:pack definite-first;}"];
  [@css ".css-11yy4ic{masonry-auto-flow:pack ordered;}"];
  [@css ".css-y43f5n{masonry-auto-flow:next definite-first;}"];
  [@css ".css-1pqqgxi{masonry-auto-flow:next ordered;}"];
  [@css ".css-c4szcr{masonry-auto-flow:ordered pack;}"];
  [@css.classes
    [
      ("css-8xmkv6", 2, "input.re:2"),
      ("css-1romcf0", 3, "input.re:3"),
      ("css-14wtm4i", 4, "input.re:4"),
      ("css-1kbru3s", 5, "input.re:5"),
      ("css-1e5v4c0", 6, "input.re:6"),
      ("css-1pmnu2", 7, "input.re:7"),
      ("css-1hzrwiq", 8, "input.re:8"),
      ("css-1dkb3hq", 9, "input.re:9"),
      ("css-1rwmryj", 10, "input.re:11"),
      ("css-1wis5x", 11, "input.re:14"),
      ("css-1uvp3oe", 12, "input.re:16"),
      ("css-fknp5t", 13, "input.re:17"),
      ("css-12s8nh7", 14, "input.re:19"),
      ("css-1bqeeto", 15, "input.re:22"),
      ("css-kbr5uc", 16, "input.re:25"),
      ("css-1444iqf", 17, "input.re:27"),
      ("css-135zij3", 18, "input.re:29"),
      ("css-ju70qx", 19, "input.re:32"),
      ("css-7d441r", 20, "input.re:36"),
      ("css-1q0l9t7", 21, "input.re:51"),
      ("css-lery5o", 22, "input.re:52"),
      ("css-1gtwuf8", 23, "input.re:53"),
      ("css-lfoij4", 24, "input.re:54"),
      ("css-xigb87", 25, "input.re:55"),
      ("css-11p358g", 26, "input.re:56"),
      ("css-ejnmq4", 27, "input.re:57"),
      ("css-13fgors", 28, "input.re:58"),
      ("css-160zami", 29, "input.re:59"),
      ("css-10dsym2", 30, "input.re:61"),
      ("css-plqe3z", 31, "input.re:63"),
      ("css-11mknvs", 32, "input.re:64"),
      ("css-vxk5x0", 33, "input.re:65"),
      ("css-j718xk", 34, "input.re:66"),
      ("css-1d356qw", 35, "input.re:67"),
      ("css-1w0mxr1", 36, "input.re:68"),
      ("css-x0l4kk", 37, "input.re:70"),
      ("css-1bjot9y", 38, "input.re:72"),
      ("css-1f3cz2m", 39, "input.re:73"),
      ("css-1u2kapf", 40, "input.re:74"),
      ("css-b0qsrj", 41, "input.re:75"),
      ("css-7feqqf", 42, "input.re:76"),
      ("css-eaaukr", 43, "input.re:77"),
      ("css-tnt9gq", 44, "input.re:78"),
      ("css-1ryd9yy", 45, "input.re:80"),
      ("css-12x3u8n", 46, "input.re:82"),
      ("css-170q08v", 47, "input.re:83"),
      ("css-1nbvhf1", 48, "input.re:84"),
      ("css-14wrpf5", 49, "input.re:85"),
      ("css-1vm7oqo", 50, "input.re:86"),
      ("css-1fxwsue", 51, "input.re:87"),
      ("css-1i0glnb", 52, "input.re:88"),
      ("css-xcj22x", 53, "input.re:89"),
      ("css-1iro9f8", 54, "input.re:91"),
      ("css-1yudxdb", 55, "input.re:93"),
      ("css-1jzxghv", 56, "input.re:94"),
      ("css-1alcbly", 57, "input.re:95"),
      ("css-1fco25a", 58, "input.re:96"),
      ("css-14xkw64", 59, "input.re:97"),
      ("css-r8ytip", 60, "input.re:98"),
      ("css-fp221c", 61, "input.re:99"),
      ("css-jzawyz", 62, "input.re:100"),
      ("css-11hkl73", 63, "input.re:101"),
      ("css-2hp12q", 64, "input.re:102"),
      ("css-z90s60", 65, "input.re:103"),
      ("css-1supb7t", 66, "input.re:104"),
      ("css-16bvfmb", 67, "input.re:105"),
      ("css-gte2mz", 68, "input.re:106"),
      ("css-141cicm", 69, "input.re:107"),
      ("css-jmb1gv", 70, "input.re:108"),
      ("css-176any9", 71, "input.re:109"),
      ("css-hepfx", 72, "input.re:110"),
      ("css-m8dy4y", 73, "input.re:111"),
      ("css-1fjbi9o", 74, "input.re:112"),
      ("css-2e1dvw", 75, "input.re:113"),
      ("css-x55s1", 76, "input.re:114"),
      ("css-2411h4", 77, "input.re:115"),
      ("css-1je34qp", 78, "input.re:116"),
      ("css-vpuk0k", 79, "input.re:117"),
      ("css-qxyez9", 80, "input.re:118"),
      ("css-x2a3bs", 81, "input.re:119"),
      ("css-1rm6oxr", 82, "input.re:120"),
      ("css-ps1o8r", 83, "input.re:121"),
      ("css-y75nk3", 84, "input.re:122"),
      ("css-1yk1z6z", 85, "input.re:123"),
      ("css-1y8376c", 86, "input.re:124"),
      ("css-14lm4a7", 87, "input.re:125"),
      ("css-kd82ie", 88, "input.re:126"),
      ("css-1poynfu", 89, "input.re:127"),
      ("css-y1btrp", 90, "input.re:128"),
      ("css-ep4nwy", 91, "input.re:129"),
      ("css-1if9icv", 92, "input.re:130"),
      ("css-m9p7nf", 93, "input.re:131"),
      ("css-1oq80y4", 94, "input.re:132"),
      ("css-itpan5", 95, "input.re:133"),
      ("css-jqpf31", 96, "input.re:134"),
      ("css-inl7hb", 97, "input.re:135"),
      ("css-qbyi9e", 98, "input.re:136"),
      ("css-11wnncw", 99, "input.re:137"),
      ("css-71gv81", 100, "input.re:138"),
      ("css-1yvqrag", 101, "input.re:139"),
      ("css-1ndcuuw", 102, "input.re:140"),
      ("css-1iaeqia", 103, "input.re:141"),
      ("css-1mlk3ov", 104, "input.re:143"),
      ("css-1x3y5pv", 105, "input.re:144"),
      ("css-rqdvk", 106, "input.re:145"),
      ("css-weyokn", 107, "input.re:146"),
      ("css-1tredh8", 108, "input.re:147"),
      ("css-1bxhscq", 109, "input.re:148"),
      ("css-rd514w", 110, "input.re:149"),
      ("css-2ms8u1", 111, "input.re:150"),
      ("css-1jw9a4j", 112, "input.re:151"),
      ("css-1acry4z", 113, "input.re:152"),
      ("css-1p0jvar", 114, "input.re:153"),
      ("css-1l1is4r", 115, "input.re:156"),
      ("css-12wrp89", 116, "input.re:157"),
      ("css-1qxch57", 117, "input.re:158"),
      ("css-1ba9526", 118, "input.re:159"),
      ("css-1mwp905", 119, "input.re:160"),
      ("css-1q7f39r", 120, "input.re:161"),
      ("css-oay3ez", 121, "input.re:163"),
      ("css-1wdsqio", 122, "input.re:165"),
      ("css-1n9g24v", 123, "input.re:166"),
      ("css-u79qsb", 124, "input.re:167"),
      ("css-1d2hbiy", 125, "input.re:168"),
      ("css-obzgud", 126, "input.re:169"),
      ("css-1bi5ntb", 127, "input.re:170"),
      ("css-1lp8669", 128, "input.re:172"),
      ("css-15kb9oe", 129, "input.re:176"),
      ("css-17h8x4", 130, "input.re:177"),
      ("css-1h8zjpk", 131, "input.re:178"),
      ("css-1ysq6c3", 132, "input.re:179"),
      ("css-17p1jjo", 133, "input.re:180"),
      ("css-195alvt", 134, "input.re:181"),
      ("css-1vwe0ce", 135, "input.re:182"),
      ("css-11yy4ic", 136, "input.re:183"),
      ("css-y43f5n", 137, "input.re:184"),
      ("css-1pqqgxi", 138, "input.re:185"),
      ("css-c4szcr", 139, "input.re:186"),
    ]
  ];
  
  CSS.make("css-8xmkv6", []);
  CSS.make("css-1romcf0", []);
  CSS.make("css-14wtm4i", []);
  CSS.make("css-1kbru3s", []);
  CSS.make("css-1e5v4c0", []);
  CSS.make("css-1pmnu2", []);
  CSS.make("css-1hzrwiq", []);
  CSS.make("css-1dkb3hq", []);
  CSS.make("css-1rwmryj", []);
  CSS.make("css-1wis5x", []);
  CSS.make("css-1uvp3oe", []);
  CSS.make("css-fknp5t", []);
  CSS.make("css-12s8nh7", []);
  CSS.make("css-1bqeeto", []);
  CSS.make("css-kbr5uc", []);
  CSS.make("css-1444iqf", []);
  CSS.make("css-135zij3", []);
  CSS.make("css-ju70qx", []);
  
  CSS.make("css-7d441r", []);
  let value =
    CSS.tracks([|
      CSS.repeatFn(
        CSS.numInt(4),
        [|
          CSS.pxFloat(10.),
          CSS.lineNames({js|[col-start]|js}),
          CSS.pxFloat(250.),
          CSS.lineNames({js|[col-end]|js}),
        |],
      ),
      CSS.pxFloat(10.),
    |]);
  CSS.make(
    "css-1q0l9t7",
    [("--1uik0ex", CSS.Types.GridTemplateColumns.toString(value))],
  );
  CSS.make("css-lery5o", []);
  CSS.make("css-1gtwuf8", []);
  CSS.make("css-lfoij4", []);
  CSS.make("css-xigb87", []);
  CSS.make("css-11p358g", []);
  CSS.make("css-ejnmq4", []);
  CSS.make("css-13fgors", []);
  CSS.make("css-160zami", []);
  CSS.make("css-10dsym2", []);
  CSS.make("css-plqe3z", []);
  CSS.make("css-11mknvs", []);
  CSS.make("css-vxk5x0", []);
  CSS.make("css-j718xk", []);
  CSS.make("css-1d356qw", []);
  CSS.make("css-1w0mxr1", []);
  CSS.make("css-x0l4kk", []);
  CSS.make("css-1bjot9y", []);
  CSS.make("css-1f3cz2m", []);
  CSS.make("css-1u2kapf", []);
  CSS.make("css-b0qsrj", []);
  CSS.make("css-7feqqf", []);
  CSS.make("css-eaaukr", []);
  CSS.make("css-tnt9gq", []);
  CSS.make("css-1ryd9yy", []);
  CSS.make("css-12x3u8n", []);
  CSS.make("css-170q08v", []);
  CSS.make("css-1nbvhf1", []);
  CSS.make("css-14wrpf5", []);
  CSS.make("css-1vm7oqo", []);
  CSS.make("css-1fxwsue", []);
  CSS.make("css-1i0glnb", []);
  CSS.make("css-xcj22x", []);
  CSS.make("css-1iro9f8", []);
  CSS.make("css-1yudxdb", []);
  CSS.make("css-1jzxghv", []);
  CSS.make("css-1alcbly", []);
  CSS.make("css-1fco25a", []);
  CSS.make("css-14xkw64", []);
  CSS.make("css-r8ytip", []);
  CSS.make("css-fp221c", []);
  CSS.make("css-jzawyz", []);
  CSS.make("css-11hkl73", []);
  CSS.make("css-2hp12q", []);
  CSS.make("css-z90s60", []);
  CSS.make("css-1supb7t", []);
  CSS.make("css-16bvfmb", []);
  CSS.make("css-gte2mz", []);
  CSS.make("css-141cicm", []);
  CSS.make("css-jmb1gv", []);
  CSS.make("css-176any9", []);
  CSS.make("css-hepfx", []);
  CSS.make("css-m8dy4y", []);
  CSS.make("css-1fjbi9o", []);
  CSS.make("css-2e1dvw", []);
  CSS.make("css-x55s1", []);
  CSS.make("css-2411h4", []);
  CSS.make("css-1je34qp", []);
  CSS.make("css-vpuk0k", []);
  CSS.make("css-qxyez9", []);
  CSS.make("css-x2a3bs", []);
  CSS.make("css-1rm6oxr", []);
  CSS.make("css-ps1o8r", []);
  CSS.make("css-y75nk3", []);
  CSS.make("css-1yk1z6z", []);
  CSS.make("css-1y8376c", []);
  CSS.make("css-14lm4a7", []);
  CSS.make("css-kd82ie", []);
  CSS.make("css-1poynfu", []);
  CSS.make("css-y1btrp", []);
  CSS.make("css-ep4nwy", []);
  CSS.make("css-1if9icv", []);
  CSS.make("css-m9p7nf", []);
  CSS.make("css-1oq80y4", []);
  CSS.make("css-itpan5", []);
  CSS.make("css-jqpf31", []);
  CSS.make("css-inl7hb", []);
  CSS.make("css-qbyi9e", []);
  CSS.make("css-11wnncw", []);
  CSS.make("css-71gv81", []);
  CSS.make("css-1yvqrag", []);
  CSS.make("css-1ndcuuw", []);
  CSS.make("css-1iaeqia", []);
  let area = `num(33);
  CSS.make("css-1mlk3ov", [("--sebrwj", CSS.Types.GridArea.toString(area))]);
  CSS.make("css-1x3y5pv", []);
  CSS.make("css-rqdvk", []);
  CSS.make("css-weyokn", []);
  CSS.make("css-1tredh8", []);
  CSS.make("css-1bxhscq", []);
  CSS.make("css-rd514w", []);
  CSS.make("css-2ms8u1", []);
  CSS.make("css-1jw9a4j", []);
  CSS.make("css-1acry4z", []);
  CSS.make("css-1p0jvar", []);
  
  CSS.make("css-1l1is4r", []);
  CSS.make("css-12wrp89", []);
  CSS.make("css-1qxch57", []);
  CSS.make("css-1ba9526", []);
  CSS.make("css-1mwp905", []);
  CSS.make("css-1q7f39r", []);
  CSS.make("css-oay3ez", []);
  CSS.make("css-1wdsqio", []);
  CSS.make("css-1n9g24v", []);
  CSS.make("css-u79qsb", []);
  CSS.make("css-1d2hbiy", []);
  CSS.make("css-obzgud", []);
  CSS.make("css-1bi5ntb", []);
  CSS.make("css-1lp8669", []);
  
  CSS.make("css-15kb9oe", []);
  CSS.make("css-17h8x4", []);
  CSS.make("css-1h8zjpk", []);
  CSS.make("css-1ysq6c3", []);
  CSS.make("css-17p1jjo", []);
  CSS.make("css-195alvt", []);
  CSS.make("css-1vwe0ce", []);
  CSS.make("css-11yy4ic", []);
  CSS.make("css-y43f5n", []);
  CSS.make("css-1pqqgxi", []);
  CSS.make("css-c4szcr", []);

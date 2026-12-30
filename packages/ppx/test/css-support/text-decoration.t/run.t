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
  [@css ".css-ptl2oi{text-decoration-line:none;}"];
  [@css ".css-ikcuvx{text-decoration-line:underline;}"];
  [@css ".css-1fy75yl{text-decoration-line:overline;}"];
  [@css ".css-k300o{text-decoration-line:line-through;}"];
  [@css ".css-1r5tseq{text-decoration-line:underline overline;}"];
  [@css ".css-ybmolu{text-decoration-color:white;}"];
  [@css ".css-1mhl9nn{text-decoration-style:solid;}"];
  [@css ".css-1fs6vg{text-decoration-style:double;}"];
  [@css ".css-195kv85{text-decoration-style:dotted;}"];
  [@css ".css-1op80y2{text-decoration-style:dashed;}"];
  [@css ".css-1mpahdd{text-decoration-style:wavy;}"];
  [@css ".css-1qve3x9{text-underline-position:auto;}"];
  [@css ".css-l37k5u{text-underline-position:under;}"];
  [@css ".css-o3jzyf{text-underline-position:left;}"];
  [@css ".css-wict7r{text-underline-position:right;}"];
  [@css ".css-106lyqr{text-underline-position:under left;}"];
  [@css ".css-axvuhy{text-underline-position:under right;}"];
  [@css ".css-degcc8{text-emphasis-style:none;}"];
  [@css ".css-23o7fz{text-emphasis-style:filled;}"];
  [@css ".css-vvxoee{text-emphasis-style:open;}"];
  [@css ".css-e60j1e{text-emphasis-style:dot;}"];
  [@css ".css-eyhm28{text-emphasis-style:circle;}"];
  [@css ".css-1m4wmc5{text-emphasis-style:double-circle;}"];
  [@css ".css-1bmey4v{text-emphasis-style:triangle;}"];
  [@css ".css-3g66e{text-emphasis-style:sesame;}"];
  [@css ".css-1m4vnib{text-emphasis-style:open dot;}"];
  [@css ".css-gzr3tg{text-emphasis-style:\"foo\";}"];
  [@css ".css-aqvbdw{text-emphasis-color:green;}"];
  [@css ".css-g3ziwy{text-emphasis:open dot green;}"];
  [@css ".css-r92f26{text-emphasis-position:over;}"];
  [@css ".css-mth91o{text-emphasis-position:under;}"];
  [@css ".css-1o0msap{text-emphasis-position:over left;}"];
  [@css ".css-bwmfew{text-emphasis-position:over right;}"];
  [@css ".css-1jgalkb{text-emphasis-position:under left;}"];
  [@css ".css-dyvvhq{text-emphasis-position:left under;}"];
  [@css ".css-1hdnj52{text-emphasis-position:under right;}"];
  [@css ".css-1r39vns{text-shadow:none;}"];
  [@css ".css-1hcppcc{text-shadow:1px 1px;}"];
  [@css ".css-kz2xqx{text-shadow:0 0 black;}"];
  [@css ".css-55pg95{text-shadow:1px 2px 3px;}"];
  [@css ".css-muyq0y{text-shadow:1px 2px 3px black;}"];
  [@css ".css-1tzy3vd{text-shadow:1px 1px, 2px 2px red;}"];
  [@css ".css-16yxxd1{text-shadow:1px 2px 3px black, 0 0 5px white;}"];
  [@css ".css-1pxd3qe{text-decoration-skip:none;}"];
  [@css ".css-1ryqk1i{text-decoration-skip:objects;}"];
  [@css ".css-9ufkug{text-decoration-skip:objects spaces;}"];
  [@css ".css-5lm0jm{text-decoration-skip:objects leading-spaces;}"];
  [@css ".css-14jjbky{text-decoration-skip:objects trailing-spaces;}"];
  [@css
    ".css-bj4aw4{text-decoration-skip:objects leading-spaces trailing-spaces;}"
  ];
  [@css
    ".css-x3xgpm{text-decoration-skip:objects leading-spaces trailing-spaces edges;}"
  ];
  [@css
    ".css-1e9pn4o{text-decoration-skip:objects leading-spaces trailing-spaces edges box-decoration;}"
  ];
  [@css ".css-1aknrmd{text-decoration-skip:objects edges;}"];
  [@css ".css-d67o4r{text-decoration-skip:objects box-decoration;}"];
  [@css ".css-e7ihl3{text-decoration-skip:spaces;}"];
  [@css ".css-sazkpc{text-decoration-skip:spaces edges;}"];
  [@css ".css-1dr4zuw{text-decoration-skip:spaces edges box-decoration;}"];
  [@css ".css-jdorxc{text-decoration-skip:spaces box-decoration;}"];
  [@css ".css-6j3ids{text-decoration-skip:leading-spaces;}"];
  [@css
    ".css-1pa05ry{text-decoration-skip:leading-spaces trailing-spaces edges;}"
  ];
  [@css
    ".css-bo1wdn{text-decoration-skip:leading-spaces trailing-spaces edges box-decoration;}"
  ];
  [@css ".css-173eauw{text-decoration-skip:edges;}"];
  [@css ".css-10t09xe{text-decoration-skip:edges box-decoration;}"];
  [@css ".css-ul35sh{text-decoration-skip:box-decoration;}"];
  [@css ".css-n8ikri{text-decoration-skip-ink:none;}"];
  [@css ".css-fd0850{text-decoration-skip-ink:auto;}"];
  [@css ".css-mp1yss{text-decoration-skip-ink:all;}"];
  [@css ".css-q3ntdx{text-decoration-skip-box:none;}"];
  [@css ".css-1rp7yuu{text-decoration-skip-box:all;}"];
  [@css ".css-10fdntr{text-decoration-skip-inset:none;}"];
  [@css ".css-6u5nhq{text-decoration-skip-inset:auto;}"];
  [@css ".css-tpsrbo{text-underline-offset:auto;}"];
  [@css ".css-kz61ou{text-underline-offset:3px;}"];
  [@css ".css-11k8pne{text-underline-offset:10%;}"];
  [@css ".css-a5iba4{text-decoration-thickness:auto;}"];
  [@css ".css-wovsof{text-decoration-thickness:from-font;}"];
  [@css ".css-16sd3dy{text-decoration-thickness:3px;}"];
  [@css ".css-ky763a{text-decoration-thickness:10%;}"];
  [@css.classes
    [
      ("css-ptl2oi", 0, "input.re:3"),
      ("css-ikcuvx", 1, "input.re:4"),
      ("css-1fy75yl", 2, "input.re:5"),
      ("css-k300o", 3, "input.re:6"),
      ("css-1r5tseq", 4, "input.re:7"),
      ("css-ybmolu", 5, "input.re:8"),
      ("css-1mhl9nn", 6, "input.re:9"),
      ("css-1fs6vg", 7, "input.re:10"),
      ("css-195kv85", 8, "input.re:11"),
      ("css-1op80y2", 9, "input.re:12"),
      ("css-1mpahdd", 10, "input.re:13"),
      ("css-1qve3x9", 11, "input.re:14"),
      ("css-l37k5u", 12, "input.re:15"),
      ("css-o3jzyf", 13, "input.re:16"),
      ("css-wict7r", 14, "input.re:17"),
      ("css-106lyqr", 15, "input.re:18"),
      ("css-axvuhy", 16, "input.re:19"),
      ("css-degcc8", 17, "input.re:20"),
      ("css-23o7fz", 18, "input.re:21"),
      ("css-vvxoee", 19, "input.re:22"),
      ("css-e60j1e", 20, "input.re:23"),
      ("css-eyhm28", 21, "input.re:24"),
      ("css-1m4wmc5", 22, "input.re:25"),
      ("css-1bmey4v", 23, "input.re:26"),
      ("css-3g66e", 24, "input.re:27"),
      ("css-1m4vnib", 25, "input.re:28"),
      ("css-gzr3tg", 26, "input.re:29"),
      ("css-aqvbdw", 27, "input.re:30"),
      ("css-g3ziwy", 28, "input.re:31"),
      ("css-r92f26", 29, "input.re:33"),
      ("css-mth91o", 30, "input.re:34"),
      ("css-1o0msap", 31, "input.re:35"),
      ("css-bwmfew", 32, "input.re:36"),
      ("css-1jgalkb", 33, "input.re:37"),
      ("css-dyvvhq", 34, "input.re:38"),
      ("css-1hdnj52", 35, "input.re:39"),
      ("css-1r39vns", 36, "input.re:42"),
      ("css-1hcppcc", 37, "input.re:44"),
      ("css-kz2xqx", 38, "input.re:46"),
      ("css-55pg95", 39, "input.re:48"),
      ("css-muyq0y", 40, "input.re:50"),
      ("css-1tzy3vd", 41, "input.re:52"),
      ("css-16yxxd1", 42, "input.re:53"),
      ("css-1pxd3qe", 43, "input.re:57"),
      ("css-1ryqk1i", 44, "input.re:58"),
      ("css-9ufkug", 45, "input.re:59"),
      ("css-5lm0jm", 46, "input.re:60"),
      ("css-14jjbky", 47, "input.re:61"),
      ("css-bj4aw4", 48, "input.re:62"),
      ("css-x3xgpm", 49, "input.re:63"),
      ("css-1e9pn4o", 50, "input.re:65"),
      ("css-1aknrmd", 51, "input.re:67"),
      ("css-d67o4r", 52, "input.re:68"),
      ("css-e7ihl3", 53, "input.re:69"),
      ("css-sazkpc", 54, "input.re:70"),
      ("css-1dr4zuw", 55, "input.re:71"),
      ("css-jdorxc", 56, "input.re:72"),
      ("css-6j3ids", 57, "input.re:73"),
      ("css-1pa05ry", 58, "input.re:74"),
      ("css-bo1wdn", 59, "input.re:76"),
      ("css-173eauw", 60, "input.re:78"),
      ("css-10t09xe", 61, "input.re:79"),
      ("css-ul35sh", 62, "input.re:80"),
      ("css-n8ikri", 63, "input.re:81"),
      ("css-fd0850", 64, "input.re:82"),
      ("css-mp1yss", 65, "input.re:83"),
      ("css-q3ntdx", 66, "input.re:84"),
      ("css-1rp7yuu", 67, "input.re:85"),
      ("css-10fdntr", 68, "input.re:86"),
      ("css-6u5nhq", 69, "input.re:87"),
      ("css-tpsrbo", 70, "input.re:88"),
      ("css-kz61ou", 71, "input.re:89"),
      ("css-11k8pne", 72, "input.re:90"),
      ("css-a5iba4", 73, "input.re:91"),
      ("css-wovsof", 74, "input.re:92"),
      ("css-16sd3dy", 75, "input.re:93"),
      ("css-ky763a", 76, "input.re:94"),
    ]
  ];
  
  CSS.make("css-ptl2oi", []);
  CSS.make("css-ikcuvx", []);
  CSS.make("css-1fy75yl", []);
  CSS.make("css-k300o", []);
  CSS.make("css-1r5tseq", []);
  CSS.make("css-ybmolu", []);
  CSS.make("css-1mhl9nn", []);
  CSS.make("css-1fs6vg", []);
  CSS.make("css-195kv85", []);
  CSS.make("css-1op80y2", []);
  CSS.make("css-1mpahdd", []);
  CSS.make("css-1qve3x9", []);
  CSS.make("css-l37k5u", []);
  CSS.make("css-o3jzyf", []);
  CSS.make("css-wict7r", []);
  CSS.make("css-106lyqr", []);
  CSS.make("css-axvuhy", []);
  CSS.make("css-degcc8", []);
  CSS.make("css-23o7fz", []);
  CSS.make("css-vvxoee", []);
  CSS.make("css-e60j1e", []);
  CSS.make("css-eyhm28", []);
  CSS.make("css-1m4wmc5", []);
  CSS.make("css-1bmey4v", []);
  CSS.make("css-3g66e", []);
  CSS.make("css-1m4vnib", []);
  CSS.make("css-gzr3tg", []);
  CSS.make("css-aqvbdw", []);
  CSS.make("css-g3ziwy", []);
  
  CSS.make("css-r92f26", []);
  CSS.make("css-mth91o", []);
  CSS.make("css-1o0msap", []);
  CSS.make("css-bwmfew", []);
  CSS.make("css-1jgalkb", []);
  CSS.make("css-dyvvhq", []);
  CSS.make("css-1hdnj52", []);
  
  CSS.make("css-1r39vns", []);
  
  CSS.make("css-1hcppcc", []);
  
  CSS.make("css-kz2xqx", []);
  
  CSS.make("css-55pg95", []);
  
  CSS.make("css-muyq0y", []);
  
  CSS.make("css-1tzy3vd", []);
  CSS.make("css-16yxxd1", []);
  
  CSS.make("css-1pxd3qe", []);
  CSS.make("css-1ryqk1i", []);
  CSS.make("css-9ufkug", []);
  CSS.make("css-5lm0jm", []);
  CSS.make("css-14jjbky", []);
  CSS.make("css-bj4aw4", []);
  CSS.make("css-x3xgpm", []);
  CSS.make("css-1e9pn4o", []);
  CSS.make("css-1aknrmd", []);
  CSS.make("css-d67o4r", []);
  CSS.make("css-e7ihl3", []);
  CSS.make("css-sazkpc", []);
  CSS.make("css-1dr4zuw", []);
  CSS.make("css-jdorxc", []);
  CSS.make("css-6j3ids", []);
  CSS.make("css-1pa05ry", []);
  CSS.make("css-bo1wdn", []);
  CSS.make("css-173eauw", []);
  CSS.make("css-10t09xe", []);
  CSS.make("css-ul35sh", []);
  CSS.make("css-n8ikri", []);
  CSS.make("css-fd0850", []);
  CSS.make("css-mp1yss", []);
  CSS.make("css-q3ntdx", []);
  CSS.make("css-1rp7yuu", []);
  CSS.make("css-10fdntr", []);
  CSS.make("css-6u5nhq", []);
  CSS.make("css-tpsrbo", []);
  CSS.make("css-kz61ou", []);
  CSS.make("css-11k8pne", []);
  CSS.make("css-a5iba4", []);
  CSS.make("css-wovsof", []);
  CSS.make("css-16sd3dy", []);
  CSS.make("css-ky763a", []);

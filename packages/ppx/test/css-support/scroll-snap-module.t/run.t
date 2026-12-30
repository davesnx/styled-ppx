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
  [@css ".css-io2msq{scroll-margin:0px;}"];
  [@css ".css-1axyxfb{scroll-margin:6px 5px;}"];
  [@css ".css-17hsjq6{scroll-margin:10px 20px 30px;}"];
  [@css ".css-sawbal{scroll-margin:10px 20px 30px 40px;}"];
  [@css ".css-14owbmw{scroll-margin:20px 3em 1in 5rem;}"];
  [@css ".css-ifoks4{scroll-margin:calc(2px);}"];
  [@css ".css-1261ull{scroll-margin:calc(3 * 25px);}"];
  [@css ".css-7usmhg{scroll-margin:calc(3 * 25px) 5px 10em calc(1vw - 5px);}"];
  [@css ".css-1dns9k{scroll-margin-block:10px;}"];
  [@css ".css-m9j47f{scroll-margin-block:10px 10px;}"];
  [@css ".css-1tnonlh{scroll-margin-block-end:10px;}"];
  [@css ".css-21g9gm{scroll-margin-block-start:10px;}"];
  [@css ".css-12mm0pk{scroll-margin-bottom:10px;}"];
  [@css ".css-1qu0lyi{scroll-margin-inline:10px;}"];
  [@css ".css-u1t4z6{scroll-margin-inline:10px 10px;}"];
  [@css ".css-1cquks8{scroll-margin-inline-start:10px;}"];
  [@css ".css-1j6efr9{scroll-margin-inline-end:10px;}"];
  [@css ".css-dszxxm{scroll-margin-left:10px;}"];
  [@css ".css-1t68ymu{scroll-margin-right:10px;}"];
  [@css ".css-ctcu7h{scroll-margin-top:10px;}"];
  [@css ".css-19fmgsa{scroll-padding:auto;}"];
  [@css ".css-1lxshvy{scroll-padding:0px;}"];
  [@css ".css-1ednn0{scroll-padding:6px 5px;}"];
  [@css ".css-bcdete{scroll-padding:10px 20px 30px;}"];
  [@css ".css-wl7rox{scroll-padding:10px 20px 30px 40px;}"];
  [@css ".css-rt4fja{scroll-padding:10px auto 30px auto;}"];
  [@css ".css-1g4age7{scroll-padding:10%;}"];
  [@css ".css-nggfru{scroll-padding:20% 3em 1in 5rem;}"];
  [@css ".css-1yosdc7{scroll-padding:calc(2px);}"];
  [@css ".css-5g71dg{scroll-padding:calc(50%);}"];
  [@css ".css-6hzuk2{scroll-padding:calc(3 * 25px);}"];
  [@css ".css-1agv1gu{scroll-padding:calc(3 * 25px) 5px 10% calc(10% - 5px);}"];
  [@css ".css-q9mepz{scroll-padding-block:10px;}"];
  [@css ".css-oko8cp{scroll-padding-block:50%;}"];
  [@css ".css-ofuw11{scroll-padding-block:10px 50%;}"];
  [@css ".css-d5lxbu{scroll-padding-block:50% 50%;}"];
  [@css ".css-1vx1r96{scroll-padding-block-end:10px;}"];
  [@css ".css-18ryaoj{scroll-padding-block-end:50%;}"];
  [@css ".css-fvrazk{scroll-padding-block-start:10px;}"];
  [@css ".css-9jnjfa{scroll-padding-block-start:50%;}"];
  [@css ".css-18ymupx{scroll-padding-bottom:10px;}"];
  [@css ".css-9kt71v{scroll-padding-bottom:50%;}"];
  [@css ".css-1s9yqnt{scroll-padding-inline:10px;}"];
  [@css ".css-1qcjmee{scroll-padding-inline:50%;}"];
  [@css ".css-168e3iy{scroll-padding-inline:10px 50%;}"];
  [@css ".css-9lzd25{scroll-padding-inline:50% 50%;}"];
  [@css ".css-13lsw5{scroll-padding-inline-end:10px;}"];
  [@css ".css-1w07ubb{scroll-padding-inline-end:50%;}"];
  [@css ".css-7t8ect{scroll-padding-inline-start:10px;}"];
  [@css ".css-1smt842{scroll-padding-inline-start:50%;}"];
  [@css ".css-10rmb5c{scroll-padding-left:10px;}"];
  [@css ".css-s7mxdo{scroll-padding-left:50%;}"];
  [@css ".css-1qhzb4l{scroll-padding-right:10px;}"];
  [@css ".css-1lcw76o{scroll-padding-right:50%;}"];
  [@css ".css-zgwmv1{scroll-padding-top:10px;}"];
  [@css ".css-1d2p3e6{scroll-padding-top:50%;}"];
  [@css ".css-sg34m5{scroll-snap-align:none;}"];
  [@css ".css-1id81vl{scroll-snap-align:start;}"];
  [@css ".css-1n8q310{scroll-snap-align:end;}"];
  [@css ".css-zdhswa{scroll-snap-align:center;}"];
  [@css ".css-4g7jhq{scroll-snap-align:none start;}"];
  [@css ".css-p4266y{scroll-snap-align:end center;}"];
  [@css ".css-1tfvn3q{scroll-snap-align:center start;}"];
  [@css ".css-6ff8i0{scroll-snap-align:end none;}"];
  [@css ".css-ont41n{scroll-snap-align:center center;}"];
  [@css ".css-xwbc20{scroll-snap-stop:normal;}"];
  [@css ".css-2vw69u{scroll-snap-stop:always;}"];
  [@css
    ".css-yffa15{-webkit-scroll-snap-type:none;-ms-scroll-snap-type:none;scroll-snap-type:none;}"
  ];
  [@css
    ".css-1y9crbn{-webkit-scroll-snap-type:x mandatory;-ms-scroll-snap-type:x mandatory;scroll-snap-type:x mandatory;}"
  ];
  [@css
    ".css-bu5ebu{-webkit-scroll-snap-type:y mandatory;-ms-scroll-snap-type:y mandatory;scroll-snap-type:y mandatory;}"
  ];
  [@css
    ".css-13dpby6{-webkit-scroll-snap-type:block mandatory;-ms-scroll-snap-type:block mandatory;scroll-snap-type:block mandatory;}"
  ];
  [@css
    ".css-1q6h72d{-webkit-scroll-snap-type:inline mandatory;-ms-scroll-snap-type:inline mandatory;scroll-snap-type:inline mandatory;}"
  ];
  [@css
    ".css-iva2iw{-webkit-scroll-snap-type:both mandatory;-ms-scroll-snap-type:both mandatory;scroll-snap-type:both mandatory;}"
  ];
  [@css
    ".css-8cmg4{-webkit-scroll-snap-type:x proximity;-ms-scroll-snap-type:x proximity;scroll-snap-type:x proximity;}"
  ];
  [@css
    ".css-1ty99gk{-webkit-scroll-snap-type:y proximity;-ms-scroll-snap-type:y proximity;scroll-snap-type:y proximity;}"
  ];
  [@css
    ".css-7dvlhd{-webkit-scroll-snap-type:block proximity;-ms-scroll-snap-type:block proximity;scroll-snap-type:block proximity;}"
  ];
  [@css
    ".css-2j61pg{-webkit-scroll-snap-type:inline proximity;-ms-scroll-snap-type:inline proximity;scroll-snap-type:inline proximity;}"
  ];
  [@css
    ".css-v61qg9{-webkit-scroll-snap-type:both proximity;-ms-scroll-snap-type:both proximity;scroll-snap-type:both proximity;}"
  ];
  [@css.classes
    [
      ("css-io2msq", 0, "input.re:2"),
      ("css-1axyxfb", 1, "input.re:3"),
      ("css-17hsjq6", 2, "input.re:4"),
      ("css-sawbal", 3, "input.re:5"),
      ("css-14owbmw", 4, "input.re:6"),
      ("css-ifoks4", 5, "input.re:7"),
      ("css-1261ull", 6, "input.re:8"),
      ("css-7usmhg", 7, "input.re:9"),
      ("css-1dns9k", 8, "input.re:10"),
      ("css-m9j47f", 9, "input.re:11"),
      ("css-1tnonlh", 10, "input.re:12"),
      ("css-21g9gm", 11, "input.re:13"),
      ("css-12mm0pk", 12, "input.re:14"),
      ("css-1qu0lyi", 13, "input.re:15"),
      ("css-u1t4z6", 14, "input.re:16"),
      ("css-1cquks8", 15, "input.re:17"),
      ("css-1j6efr9", 16, "input.re:18"),
      ("css-dszxxm", 17, "input.re:19"),
      ("css-1t68ymu", 18, "input.re:20"),
      ("css-ctcu7h", 19, "input.re:21"),
      ("css-19fmgsa", 20, "input.re:22"),
      ("css-1lxshvy", 21, "input.re:23"),
      ("css-1ednn0", 22, "input.re:24"),
      ("css-bcdete", 23, "input.re:25"),
      ("css-wl7rox", 24, "input.re:26"),
      ("css-rt4fja", 25, "input.re:27"),
      ("css-1g4age7", 26, "input.re:28"),
      ("css-nggfru", 27, "input.re:29"),
      ("css-1yosdc7", 28, "input.re:30"),
      ("css-5g71dg", 29, "input.re:31"),
      ("css-6hzuk2", 30, "input.re:32"),
      ("css-1agv1gu", 31, "input.re:33"),
      ("css-q9mepz", 32, "input.re:34"),
      ("css-oko8cp", 33, "input.re:35"),
      ("css-ofuw11", 34, "input.re:36"),
      ("css-d5lxbu", 35, "input.re:37"),
      ("css-1vx1r96", 36, "input.re:38"),
      ("css-18ryaoj", 37, "input.re:39"),
      ("css-fvrazk", 38, "input.re:40"),
      ("css-9jnjfa", 39, "input.re:41"),
      ("css-18ymupx", 40, "input.re:42"),
      ("css-9kt71v", 41, "input.re:43"),
      ("css-1s9yqnt", 42, "input.re:44"),
      ("css-1qcjmee", 43, "input.re:45"),
      ("css-168e3iy", 44, "input.re:46"),
      ("css-9lzd25", 45, "input.re:47"),
      ("css-13lsw5", 46, "input.re:48"),
      ("css-1w07ubb", 47, "input.re:49"),
      ("css-7t8ect", 48, "input.re:50"),
      ("css-1smt842", 49, "input.re:51"),
      ("css-10rmb5c", 50, "input.re:52"),
      ("css-s7mxdo", 51, "input.re:53"),
      ("css-1qhzb4l", 52, "input.re:54"),
      ("css-1lcw76o", 53, "input.re:55"),
      ("css-zgwmv1", 54, "input.re:56"),
      ("css-1d2p3e6", 55, "input.re:57"),
      ("css-sg34m5", 56, "input.re:58"),
      ("css-1id81vl", 57, "input.re:59"),
      ("css-1n8q310", 58, "input.re:60"),
      ("css-zdhswa", 59, "input.re:61"),
      ("css-4g7jhq", 60, "input.re:62"),
      ("css-p4266y", 61, "input.re:63"),
      ("css-1tfvn3q", 62, "input.re:64"),
      ("css-6ff8i0", 63, "input.re:65"),
      ("css-ont41n", 64, "input.re:66"),
      ("css-xwbc20", 65, "input.re:67"),
      ("css-2vw69u", 66, "input.re:68"),
      ("css-yffa15", 67, "input.re:69"),
      ("css-1y9crbn", 68, "input.re:70"),
      ("css-bu5ebu", 69, "input.re:71"),
      ("css-13dpby6", 70, "input.re:72"),
      ("css-1q6h72d", 71, "input.re:73"),
      ("css-iva2iw", 72, "input.re:74"),
      ("css-8cmg4", 73, "input.re:75"),
      ("css-1ty99gk", 74, "input.re:76"),
      ("css-7dvlhd", 75, "input.re:77"),
      ("css-2j61pg", 76, "input.re:78"),
      ("css-v61qg9", 77, "input.re:79"),
    ]
  ];
  
  CSS.make("css-io2msq", []);
  CSS.make("css-1axyxfb", []);
  CSS.make("css-17hsjq6", []);
  CSS.make("css-sawbal", []);
  CSS.make("css-14owbmw", []);
  CSS.make("css-ifoks4", []);
  CSS.make("css-1261ull", []);
  CSS.make("css-7usmhg", []);
  CSS.make("css-1dns9k", []);
  CSS.make("css-m9j47f", []);
  CSS.make("css-1tnonlh", []);
  CSS.make("css-21g9gm", []);
  CSS.make("css-12mm0pk", []);
  CSS.make("css-1qu0lyi", []);
  CSS.make("css-u1t4z6", []);
  CSS.make("css-1cquks8", []);
  CSS.make("css-1j6efr9", []);
  CSS.make("css-dszxxm", []);
  CSS.make("css-1t68ymu", []);
  CSS.make("css-ctcu7h", []);
  CSS.make("css-19fmgsa", []);
  CSS.make("css-1lxshvy", []);
  CSS.make("css-1ednn0", []);
  CSS.make("css-bcdete", []);
  CSS.make("css-wl7rox", []);
  CSS.make("css-rt4fja", []);
  CSS.make("css-1g4age7", []);
  CSS.make("css-nggfru", []);
  CSS.make("css-1yosdc7", []);
  CSS.make("css-5g71dg", []);
  CSS.make("css-6hzuk2", []);
  CSS.make("css-1agv1gu", []);
  CSS.make("css-q9mepz", []);
  CSS.make("css-oko8cp", []);
  CSS.make("css-ofuw11", []);
  CSS.make("css-d5lxbu", []);
  CSS.make("css-1vx1r96", []);
  CSS.make("css-18ryaoj", []);
  CSS.make("css-fvrazk", []);
  CSS.make("css-9jnjfa", []);
  CSS.make("css-18ymupx", []);
  CSS.make("css-9kt71v", []);
  CSS.make("css-1s9yqnt", []);
  CSS.make("css-1qcjmee", []);
  CSS.make("css-168e3iy", []);
  CSS.make("css-9lzd25", []);
  CSS.make("css-13lsw5", []);
  CSS.make("css-1w07ubb", []);
  CSS.make("css-7t8ect", []);
  CSS.make("css-1smt842", []);
  CSS.make("css-10rmb5c", []);
  CSS.make("css-s7mxdo", []);
  CSS.make("css-1qhzb4l", []);
  CSS.make("css-1lcw76o", []);
  CSS.make("css-zgwmv1", []);
  CSS.make("css-1d2p3e6", []);
  CSS.make("css-sg34m5", []);
  CSS.make("css-1id81vl", []);
  CSS.make("css-1n8q310", []);
  CSS.make("css-zdhswa", []);
  CSS.make("css-4g7jhq", []);
  CSS.make("css-p4266y", []);
  CSS.make("css-1tfvn3q", []);
  CSS.make("css-6ff8i0", []);
  CSS.make("css-ont41n", []);
  CSS.make("css-xwbc20", []);
  CSS.make("css-2vw69u", []);
  CSS.make("css-yffa15", []);
  CSS.make("css-1y9crbn", []);
  CSS.make("css-bu5ebu", []);
  CSS.make("css-13dpby6", []);
  CSS.make("css-1q6h72d", []);
  CSS.make("css-iva2iw", []);
  CSS.make("css-8cmg4", []);
  CSS.make("css-1ty99gk", []);
  CSS.make("css-7dvlhd", []);
  CSS.make("css-2j61pg", []);
  CSS.make("css-v61qg9", []);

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
  [@css
    ".css-lpf7s2{-webkit-transform:none;-moz-transform:none;-ms-transform:none;transform:none;}"
  ];
  [@css
    ".css-14di5jk{-webkit-transform:translate(5px);-moz-transform:translate(5px);-ms-transform:translate(5px);transform:translate(5px);}"
  ];
  [@css
    ".css-19yj3pf{-webkit-transform:translate(5px, 10px);-moz-transform:translate(5px, 10px);-ms-transform:translate(5px, 10px);transform:translate(5px, 10px);}"
  ];
  [@css
    ".css-1st85h5{-webkit-transform:translateY(5px);-moz-transform:translateY(5px);-ms-transform:translateY(5px);transform:translateY(5px);}"
  ];
  [@css
    ".css-7ptmhr{-webkit-transform:translateX(5px);-moz-transform:translateX(5px);-ms-transform:translateX(5px);transform:translateX(5px);}"
  ];
  [@css
    ".css-1s0bv9k{-webkit-transform:translateY(5%);-moz-transform:translateY(5%);-ms-transform:translateY(5%);transform:translateY(5%);}"
  ];
  [@css
    ".css-keo34u{-webkit-transform:translateX(5%);-moz-transform:translateX(5%);-ms-transform:translateX(5%);transform:translateX(5%);}"
  ];
  [@css
    ".css-xf12ra{-webkit-transform:scale(2);-moz-transform:scale(2);-ms-transform:scale(2);transform:scale(2);}"
  ];
  [@css
    ".css-1h9rs05{-webkit-transform:scale(2, -1);-moz-transform:scale(2, -1);-ms-transform:scale(2, -1);transform:scale(2, -1);}"
  ];
  [@css
    ".css-9g1hom{-webkit-transform:scaleX(2);-moz-transform:scaleX(2);-ms-transform:scaleX(2);transform:scaleX(2);}"
  ];
  [@css
    ".css-1exacto{-webkit-transform:scaleY(2.5);-moz-transform:scaleY(2.5);-ms-transform:scaleY(2.5);transform:scaleY(2.5);}"
  ];
  [@css
    ".css-1mz3qpn{-webkit-transform:rotate(45deg);-moz-transform:rotate(45deg);-ms-transform:rotate(45deg);transform:rotate(45deg);}"
  ];
  [@css
    ".css-i1vsg9{-webkit-transform:skew(45deg);-moz-transform:skew(45deg);-ms-transform:skew(45deg);transform:skew(45deg);}"
  ];
  [@css
    ".css-86zgzh{-webkit-transform:skew(45deg, 15deg);-moz-transform:skew(45deg, 15deg);-ms-transform:skew(45deg, 15deg);transform:skew(45deg, 15deg);}"
  ];
  [@css
    ".css-1e9u5w3{-webkit-transform:skewX(45deg);-moz-transform:skewX(45deg);-ms-transform:skewX(45deg);transform:skewX(45deg);}"
  ];
  [@css
    ".css-1fogk1k{-webkit-transform:skewY(45deg);-moz-transform:skewY(45deg);-ms-transform:skewY(45deg);transform:skewY(45deg);}"
  ];
  [@css
    ".css-1ld4lgw{-webkit-transform:translate(50px, -24px) skew(0, 22.5deg);-moz-transform:translate(50px, -24px) skew(0, 22.5deg);-ms-transform:translate(50px, -24px) skew(0, 22.5deg);transform:translate(50px, -24px) skew(0, 22.5deg);}"
  ];
  [@css
    ".css-7enpte{-webkit-transform:translate3d(0, 0, 5px);-moz-transform:translate3d(0, 0, 5px);-ms-transform:translate3d(0, 0, 5px);transform:translate3d(0, 0, 5px);}"
  ];
  [@css
    ".css-12n861j{-webkit-transform:translateZ(5px);-moz-transform:translateZ(5px);-ms-transform:translateZ(5px);transform:translateZ(5px);}"
  ];
  [@css
    ".css-1cwsi7e{-webkit-transform:scale3d(1, 0, -1);-moz-transform:scale3d(1, 0, -1);-ms-transform:scale3d(1, 0, -1);transform:scale3d(1, 0, -1);}"
  ];
  [@css
    ".css-1dyotkt{-webkit-transform:scaleZ(1.5);-moz-transform:scaleZ(1.5);-ms-transform:scaleZ(1.5);transform:scaleZ(1.5);}"
  ];
  [@css
    ".css-oli8w2{-webkit-transform:rotate3d(1, 1, 1, 45deg);-moz-transform:rotate3d(1, 1, 1, 45deg);-ms-transform:rotate3d(1, 1, 1, 45deg);transform:rotate3d(1, 1, 1, 45deg);}"
  ];
  [@css
    ".css-14kh4y{-webkit-transform:rotateX(-45deg);-moz-transform:rotateX(-45deg);-ms-transform:rotateX(-45deg);transform:rotateX(-45deg);}"
  ];
  [@css
    ".css-1cosf8p{-webkit-transform:rotateY(-45deg);-moz-transform:rotateY(-45deg);-ms-transform:rotateY(-45deg);transform:rotateY(-45deg);}"
  ];
  [@css
    ".css-1lb8x6y{-webkit-transform:rotateZ(-45deg);-moz-transform:rotateZ(-45deg);-ms-transform:rotateZ(-45deg);transform:rotateZ(-45deg);}"
  ];
  [@css
    ".css-1btfg4b{-webkit-transform:translate3d(50px, -24px, 5px) rotate3d(1, 2, 3, 180deg) scale3d(-1, 0, 0.5);-moz-transform:translate3d(50px, -24px, 5px) rotate3d(1, 2, 3, 180deg) scale3d(-1, 0, 0.5);-ms-transform:translate3d(50px, -24px, 5px) rotate3d(1, 2, 3, 180deg) scale3d(-1, 0, 0.5);transform:translate3d(50px, -24px, 5px) rotate3d(1, 2, 3, 180deg) scale3d(-1, 0, 0.5);}"
  ];
  [@css
    ".css-15gr9sn{-webkit-transform:perspective(600px);-moz-transform:perspective(600px);-ms-transform:perspective(600px);transform:perspective(600px);}"
  ];
  [@css ".css-17cvque{transform-origin:10px;}"];
  [@css ".css-8fsfmt{transform-origin:top;}"];
  [@css ".css-ou8oas{transform-origin:top left;}"];
  [@css ".css-1gjtwsa{transform-origin:50% 100%;}"];
  [@css ".css-tn5sqk{transform-origin:left 0%;}"];
  [@css ".css-1yzxfbe{transform-origin:left 50% 0;}"];
  [@css ".css-1to5xjg{transform-box:border-box;}"];
  [@css ".css-1x8q6c6{transform-box:fill-box;}"];
  [@css ".css-waz84w{transform-box:view-box;}"];
  [@css ".css-tcvaaz{transform-box:content-box;}"];
  [@css ".css-1y3plbi{transform-box:stroke-box;}"];
  [@css ".css-o2n4oe{translate:none;}"];
  [@css ".css-oopc8l{translate:50%;}"];
  [@css ".css-1n02h2d{translate:50% 50%;}"];
  [@css ".css-1sny5fa{translate:50% 50% 10px;}"];
  [@css ".css-1y16k7t{scale:none;}"];
  [@css ".css-1a144vq{scale:2;}"];
  [@css ".css-1rk7v4w{scale:2 2;}"];
  [@css ".css-oql4ka{scale:2 2 2;}"];
  [@css ".css-nyxpma{rotate:none;}"];
  [@css ".css-1j6ebc7{rotate:45deg;}"];
  [@css ".css-powe60{rotate:x 45deg;}"];
  [@css ".css-1ef86ie{rotate:y 45deg;}"];
  [@css ".css-1j6jhse{rotate:z 45deg;}"];
  [@css ".css-1fwnzkm{rotate:-1 0 2 45deg;}"];
  [@css ".css-1qyl0pl{rotate:45deg x;}"];
  [@css ".css-u6ur2t{rotate:45deg y;}"];
  [@css ".css-1ori98t{rotate:45deg z;}"];
  [@css ".css-uzaqoy{rotate:45deg -1 0 2;}"];
  [@css ".css-1xn29wo{transform-style:flat;}"];
  [@css ".css-x0ev3v{transform-style:preserve-3d;}"];
  [@css ".css-11k2drd{perspective:none;}"];
  [@css ".css-v6qg2o{perspective:600px;}"];
  [@css ".css-35fuhl{perspective-origin:10px;}"];
  [@css ".css-x1bpjf{perspective-origin:top;}"];
  [@css ".css-dj1x0q{perspective-origin:top left;}"];
  [@css ".css-y5vpa4{perspective-origin:50% 100%;}"];
  [@css ".css-b0jwhs{perspective-origin:left 0%;}"];
  [@css
    ".css-t98c6n{-webkit-backface-visibility:visible;backface-visibility:visible;}"
  ];
  [@css
    ".css-13avsgl{-webkit-backface-visibility:hidden;backface-visibility:hidden;}"
  ];
  [@css.classes
    [
      ("css-lpf7s2", 0, "input.re:2"),
      ("css-14di5jk", 1, "input.re:3"),
      ("css-19yj3pf", 2, "input.re:4"),
      ("css-1st85h5", 3, "input.re:5"),
      ("css-7ptmhr", 4, "input.re:6"),
      ("css-1s0bv9k", 5, "input.re:7"),
      ("css-keo34u", 6, "input.re:8"),
      ("css-xf12ra", 7, "input.re:9"),
      ("css-1h9rs05", 8, "input.re:10"),
      ("css-9g1hom", 9, "input.re:11"),
      ("css-1exacto", 10, "input.re:12"),
      ("css-1mz3qpn", 11, "input.re:13"),
      ("css-i1vsg9", 12, "input.re:14"),
      ("css-86zgzh", 13, "input.re:15"),
      ("css-1e9u5w3", 14, "input.re:16"),
      ("css-1fogk1k", 15, "input.re:17"),
      ("css-1ld4lgw", 16, "input.re:20"),
      ("css-7enpte", 17, "input.re:21"),
      ("css-12n861j", 18, "input.re:22"),
      ("css-1cwsi7e", 19, "input.re:23"),
      ("css-1dyotkt", 20, "input.re:24"),
      ("css-oli8w2", 21, "input.re:25"),
      ("css-14kh4y", 22, "input.re:26"),
      ("css-1cosf8p", 23, "input.re:27"),
      ("css-1lb8x6y", 24, "input.re:28"),
      ("css-1btfg4b", 25, "input.re:32"),
      ("css-15gr9sn", 26, "input.re:34"),
      ("css-17cvque", 27, "input.re:35"),
      ("css-8fsfmt", 28, "input.re:36"),
      ("css-ou8oas", 29, "input.re:37"),
      ("css-1gjtwsa", 30, "input.re:38"),
      ("css-tn5sqk", 31, "input.re:39"),
      ("css-1yzxfbe", 32, "input.re:40"),
      ("css-1to5xjg", 33, "input.re:41"),
      ("css-1x8q6c6", 34, "input.re:42"),
      ("css-waz84w", 35, "input.re:43"),
      ("css-tcvaaz", 36, "input.re:44"),
      ("css-1y3plbi", 37, "input.re:45"),
      ("css-o2n4oe", 38, "input.re:48"),
      ("css-oopc8l", 39, "input.re:49"),
      ("css-1n02h2d", 40, "input.re:50"),
      ("css-1sny5fa", 41, "input.re:51"),
      ("css-1y16k7t", 42, "input.re:52"),
      ("css-1a144vq", 43, "input.re:53"),
      ("css-1rk7v4w", 44, "input.re:54"),
      ("css-oql4ka", 45, "input.re:55"),
      ("css-nyxpma", 46, "input.re:56"),
      ("css-1j6ebc7", 47, "input.re:57"),
      ("css-powe60", 48, "input.re:58"),
      ("css-1ef86ie", 49, "input.re:59"),
      ("css-1j6jhse", 50, "input.re:60"),
      ("css-1fwnzkm", 51, "input.re:61"),
      ("css-1qyl0pl", 52, "input.re:62"),
      ("css-u6ur2t", 53, "input.re:63"),
      ("css-1ori98t", 54, "input.re:64"),
      ("css-uzaqoy", 55, "input.re:65"),
      ("css-1xn29wo", 56, "input.re:66"),
      ("css-x0ev3v", 57, "input.re:67"),
      ("css-11k2drd", 58, "input.re:68"),
      ("css-v6qg2o", 59, "input.re:69"),
      ("css-35fuhl", 60, "input.re:70"),
      ("css-x1bpjf", 61, "input.re:71"),
      ("css-dj1x0q", 62, "input.re:72"),
      ("css-y5vpa4", 63, "input.re:73"),
      ("css-b0jwhs", 64, "input.re:74"),
      ("css-t98c6n", 65, "input.re:75"),
      ("css-13avsgl", 66, "input.re:76"),
    ]
  ];
  
  CSS.make("css-lpf7s2", []);
  CSS.make("css-14di5jk", []);
  CSS.make("css-19yj3pf", []);
  CSS.make("css-1st85h5", []);
  CSS.make("css-7ptmhr", []);
  CSS.make("css-1s0bv9k", []);
  CSS.make("css-keo34u", []);
  CSS.make("css-xf12ra", []);
  CSS.make("css-1h9rs05", []);
  CSS.make("css-9g1hom", []);
  CSS.make("css-1exacto", []);
  CSS.make("css-1mz3qpn", []);
  CSS.make("css-i1vsg9", []);
  CSS.make("css-86zgzh", []);
  CSS.make("css-1e9u5w3", []);
  CSS.make("css-1fogk1k", []);
  
  CSS.make("css-1ld4lgw", []);
  CSS.make("css-7enpte", []);
  CSS.make("css-12n861j", []);
  CSS.make("css-1cwsi7e", []);
  CSS.make("css-1dyotkt", []);
  CSS.make("css-oli8w2", []);
  CSS.make("css-14kh4y", []);
  CSS.make("css-1cosf8p", []);
  CSS.make("css-1lb8x6y", []);
  
  CSS.make("css-1btfg4b", []);
  CSS.make("css-15gr9sn", []);
  CSS.make("css-17cvque", []);
  CSS.make("css-8fsfmt", []);
  CSS.make("css-ou8oas", []);
  CSS.make("css-1gjtwsa", []);
  CSS.make("css-tn5sqk", []);
  CSS.make("css-1yzxfbe", []);
  CSS.make("css-1to5xjg", []);
  CSS.make("css-1x8q6c6", []);
  CSS.make("css-waz84w", []);
  CSS.make("css-tcvaaz", []);
  CSS.make("css-1y3plbi", []);
  
  CSS.make("css-o2n4oe", []);
  CSS.make("css-oopc8l", []);
  CSS.make("css-1n02h2d", []);
  CSS.make("css-1sny5fa", []);
  CSS.make("css-1y16k7t", []);
  CSS.make("css-1a144vq", []);
  CSS.make("css-1rk7v4w", []);
  CSS.make("css-oql4ka", []);
  CSS.make("css-nyxpma", []);
  CSS.make("css-1j6ebc7", []);
  CSS.make("css-powe60", []);
  CSS.make("css-1ef86ie", []);
  CSS.make("css-1j6jhse", []);
  CSS.make("css-1fwnzkm", []);
  CSS.make("css-1qyl0pl", []);
  CSS.make("css-u6ur2t", []);
  CSS.make("css-1ori98t", []);
  CSS.make("css-uzaqoy", []);
  CSS.make("css-1xn29wo", []);
  CSS.make("css-x0ev3v", []);
  CSS.make("css-11k2drd", []);
  CSS.make("css-v6qg2o", []);
  CSS.make("css-35fuhl", []);
  CSS.make("css-x1bpjf", []);
  CSS.make("css-dj1x0q", []);
  CSS.make("css-y5vpa4", []);
  CSS.make("css-b0jwhs", []);
  CSS.make("css-t98c6n", []);
  CSS.make("css-13avsgl", []);

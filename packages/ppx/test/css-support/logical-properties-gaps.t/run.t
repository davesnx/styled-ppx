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
  [@css ".css-f5fwu8{margin-block-start:auto;}"];
  [@css ".css-125q5bm{margin-block-start:0;}"];
  [@css ".css-yx3kbu{margin-block-start:10%;}"];
  [@css ".css-19uteae{margin-block-start:calc(10px + 5%);}"];
  [@css ".css-1l4j1uw{margin-block-end:auto;}"];
  [@css ".css-1csyrxz{margin-block-end:0;}"];
  [@css ".css-1r7mb98{margin-block-end:10%;}"];
  [@css ".css-74al5s{margin-block-end:calc(10px + 5%);}"];
  [@css
    ".css-uq6oyx{-webkit-margin-inline-start:auto;margin-inline-start:auto;}"
  ];
  [@css ".css-xp4c56{-webkit-margin-inline-start:0;margin-inline-start:0;}"];
  [@css ".css-oijapi{-webkit-margin-inline-start:10%;margin-inline-start:10%;}"];
  [@css
    ".css-141zus8{-webkit-margin-inline-start:calc(10px + 5%);margin-inline-start:calc(10px + 5%);}"
  ];
  [@css ".css-mw4rtt{-webkit-margin-inline-end:auto;margin-inline-end:auto;}"];
  [@css ".css-15gxn1t{-webkit-margin-inline-end:0;margin-inline-end:0;}"];
  [@css ".css-18g97e4{-webkit-margin-inline-end:10%;margin-inline-end:10%;}"];
  [@css
    ".css-1t6pd3f{-webkit-margin-inline-end:calc(10px + 5%);margin-inline-end:calc(10px + 5%);}"
  ];
  [@css ".css-1u40wm1{padding-block-start:0;}"];
  [@css ".css-6y3ot6{padding-block-start:10%;}"];
  [@css ".css-1gp8sqk{padding-block-start:calc(10px + 5%);}"];
  [@css ".css-1j3s89m{padding-block-end:0;}"];
  [@css ".css-1k6k7d0{padding-block-end:10%;}"];
  [@css ".css-1n4l3z1{padding-block-end:calc(10px + 5%);}"];
  [@css ".css-1fo799n{-webkit-padding-inline-start:0;padding-inline-start:0;}"];
  [@css
    ".css-15e5271{-webkit-padding-inline-start:10%;padding-inline-start:10%;}"
  ];
  [@css
    ".css-kvaw0g{-webkit-padding-inline-start:calc(10px + 5%);padding-inline-start:calc(10px + 5%);}"
  ];
  [@css ".css-16t5kp9{-webkit-padding-inline-end:0;padding-inline-end:0;}"];
  [@css ".css-am77h3{-webkit-padding-inline-end:10%;padding-inline-end:10%;}"];
  [@css
    ".css-1prq2dj{-webkit-padding-inline-end:calc(10px + 5%);padding-inline-end:calc(10px + 5%);}"
  ];
  [@css ".css-e0m5fg{margin-block:auto auto;}"];
  [@css ".css-11clco5{margin-block:10px 20px;}"];
  [@css ".css-1gnsmqp{margin-block:10% 20%;}"];
  [@css ".css-g0dhfg{margin-inline:auto auto;}"];
  [@css ".css-101otkx{margin-inline:10px 20px;}"];
  [@css ".css-19hpbtd{margin-inline:10% 20%;}"];
  [@css ".css-z85m59{padding-block:10px 20px;}"];
  [@css ".css-ox4kvy{padding-block:10% 20%;}"];
  [@css ".css-14v2a87{padding-inline:10px 20px;}"];
  [@css ".css-162od30{padding-inline:10% 20%;}"];
  [@css ".css-awu8gw{border-block-width:thin;}"];
  [@css ".css-1qcuc9l{border-block-width:medium;}"];
  [@css ".css-19qqeqr{border-block-width:thick;}"];
  [@css ".css-1miuhvb{border-block-width:2px;}"];
  [@css ".css-kp5zlf{border-inline-width:thin;}"];
  [@css ".css-ro1sql{border-inline-width:medium;}"];
  [@css ".css-ohsxp3{border-inline-width:thick;}"];
  [@css ".css-1kzjv1x{border-inline-width:2px;}"];
  [@css ".css-1s4o8z8{border-block-style:none;}"];
  [@css ".css-1ko1djb{border-block-style:solid;}"];
  [@css ".css-gzq466{border-block-style:dashed;}"];
  [@css ".css-14v2j9n{border-inline-style:none;}"];
  [@css ".css-yiikbi{border-inline-style:solid;}"];
  [@css ".css-1cjqeo9{border-inline-style:dashed;}"];
  [@css.classes
    [
      ("css-f5fwu8", 0, "input.re:4"),
      ("css-125q5bm", 1, "input.re:5"),
      ("css-yx3kbu", 2, "input.re:6"),
      ("css-19uteae", 3, "input.re:7"),
      ("css-1l4j1uw", 4, "input.re:8"),
      ("css-1csyrxz", 5, "input.re:9"),
      ("css-1r7mb98", 6, "input.re:10"),
      ("css-74al5s", 7, "input.re:11"),
      ("css-uq6oyx", 8, "input.re:14"),
      ("css-xp4c56", 9, "input.re:15"),
      ("css-oijapi", 10, "input.re:16"),
      ("css-141zus8", 11, "input.re:17"),
      ("css-mw4rtt", 12, "input.re:18"),
      ("css-15gxn1t", 13, "input.re:19"),
      ("css-18g97e4", 14, "input.re:20"),
      ("css-1t6pd3f", 15, "input.re:21"),
      ("css-1u40wm1", 16, "input.re:24"),
      ("css-6y3ot6", 17, "input.re:25"),
      ("css-1gp8sqk", 18, "input.re:26"),
      ("css-1j3s89m", 19, "input.re:27"),
      ("css-1k6k7d0", 20, "input.re:28"),
      ("css-1n4l3z1", 21, "input.re:29"),
      ("css-1fo799n", 22, "input.re:32"),
      ("css-15e5271", 23, "input.re:33"),
      ("css-kvaw0g", 24, "input.re:34"),
      ("css-16t5kp9", 25, "input.re:35"),
      ("css-am77h3", 26, "input.re:36"),
      ("css-1prq2dj", 27, "input.re:37"),
      ("css-e0m5fg", 28, "input.re:40"),
      ("css-11clco5", 29, "input.re:41"),
      ("css-1gnsmqp", 30, "input.re:42"),
      ("css-g0dhfg", 31, "input.re:43"),
      ("css-101otkx", 32, "input.re:44"),
      ("css-19hpbtd", 33, "input.re:45"),
      ("css-z85m59", 34, "input.re:48"),
      ("css-ox4kvy", 35, "input.re:49"),
      ("css-14v2a87", 36, "input.re:50"),
      ("css-162od30", 37, "input.re:51"),
      ("css-awu8gw", 38, "input.re:54"),
      ("css-1qcuc9l", 39, "input.re:55"),
      ("css-19qqeqr", 40, "input.re:56"),
      ("css-1miuhvb", 41, "input.re:57"),
      ("css-kp5zlf", 42, "input.re:58"),
      ("css-ro1sql", 43, "input.re:59"),
      ("css-ohsxp3", 44, "input.re:60"),
      ("css-1kzjv1x", 45, "input.re:61"),
      ("css-1s4o8z8", 46, "input.re:64"),
      ("css-1ko1djb", 47, "input.re:65"),
      ("css-gzq466", 48, "input.re:66"),
      ("css-14v2j9n", 49, "input.re:67"),
      ("css-yiikbi", 50, "input.re:68"),
      ("css-1cjqeo9", 51, "input.re:69"),
    ]
  ];
  
  CSS.make("css-f5fwu8", []);
  CSS.make("css-125q5bm", []);
  CSS.make("css-yx3kbu", []);
  CSS.make("css-19uteae", []);
  CSS.make("css-1l4j1uw", []);
  CSS.make("css-1csyrxz", []);
  CSS.make("css-1r7mb98", []);
  CSS.make("css-74al5s", []);
  
  CSS.make("css-uq6oyx", []);
  CSS.make("css-xp4c56", []);
  CSS.make("css-oijapi", []);
  CSS.make("css-141zus8", []);
  CSS.make("css-mw4rtt", []);
  CSS.make("css-15gxn1t", []);
  CSS.make("css-18g97e4", []);
  CSS.make("css-1t6pd3f", []);
  
  CSS.make("css-1u40wm1", []);
  CSS.make("css-6y3ot6", []);
  CSS.make("css-1gp8sqk", []);
  CSS.make("css-1j3s89m", []);
  CSS.make("css-1k6k7d0", []);
  CSS.make("css-1n4l3z1", []);
  
  CSS.make("css-1fo799n", []);
  CSS.make("css-15e5271", []);
  CSS.make("css-kvaw0g", []);
  CSS.make("css-16t5kp9", []);
  CSS.make("css-am77h3", []);
  CSS.make("css-1prq2dj", []);
  
  CSS.make("css-e0m5fg", []);
  CSS.make("css-11clco5", []);
  CSS.make("css-1gnsmqp", []);
  CSS.make("css-g0dhfg", []);
  CSS.make("css-101otkx", []);
  CSS.make("css-19hpbtd", []);
  
  CSS.make("css-z85m59", []);
  CSS.make("css-ox4kvy", []);
  CSS.make("css-14v2a87", []);
  CSS.make("css-162od30", []);
  
  CSS.make("css-awu8gw", []);
  CSS.make("css-1qcuc9l", []);
  CSS.make("css-19qqeqr", []);
  CSS.make("css-1miuhvb", []);
  CSS.make("css-kp5zlf", []);
  CSS.make("css-ro1sql", []);
  CSS.make("css-ohsxp3", []);
  CSS.make("css-1kzjv1x", []);
  
  CSS.make("css-1s4o8z8", []);
  CSS.make("css-1ko1djb", []);
  CSS.make("css-gzq466", []);
  CSS.make("css-14v2j9n", []);
  CSS.make("css-yiikbi", []);
  CSS.make("css-1cjqeo9", []);

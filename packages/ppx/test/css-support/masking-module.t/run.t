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
    ".css-ng9xqy{-webkit-clip-path:url(\"#clip\");clip-path:url(\"#clip\");}"
  ];
  [@css ".css-rq9m40{-webkit-clip-path:inset(50%);clip-path:inset(50%);}"];
  [@css
    ".css-1yucbio{-webkit-clip-path:path(\"M 20 20 H 80 V 30\");clip-path:path(\"M 20 20 H 80 V 30\");}"
  ];
  [@css
    ".css-eu7p2t{-webkit-clip-path:polygon(50% 100%, 0 0, 100% 0);clip-path:polygon(50% 100%, 0 0, 100% 0);}"
  ];
  [@css
    ".css-1vg3x7i{-webkit-clip-path:polygon(evenodd, 0% 0%, 50% 50%, 0% 100%);clip-path:polygon(evenodd, 0% 0%, 50% 50%, 0% 100%);}"
  ];
  [@css
    ".css-1x0c4mv{-webkit-clip-path:polygon(nonzero, 0% 0%, 50% 50%, 0% 100%);clip-path:polygon(nonzero, 0% 0%, 50% 50%, 0% 100%);}"
  ];
  [@css ".css-rpanql{-webkit-clip-path:border-box;clip-path:border-box;}"];
  [@css ".css-fhz9lt{-webkit-clip-path:padding-box;clip-path:padding-box;}"];
  [@css ".css-zywm7h{-webkit-clip-path:content-box;clip-path:content-box;}"];
  [@css ".css-2i862o{-webkit-clip-path:margin-box;clip-path:margin-box;}"];
  [@css ".css-8hll1o{-webkit-clip-path:fill-box;clip-path:fill-box;}"];
  [@css ".css-f7pdbw{-webkit-clip-path:stroke-box;clip-path:stroke-box;}"];
  [@css ".css-14l3gqw{-webkit-clip-path:view-box;clip-path:view-box;}"];
  [@css ".css-eeqcvh{-webkit-clip-path:none;clip-path:none;}"];
  [@css ".css-1wr9eui{clip-rule:nonzero;}"];
  [@css ".css-k8eup1{clip-rule:evenodd;}"];
  [@css ".css-1s04zib{-webkit-mask-image:none;mask-image:none;}"];
  [@css
    ".css-o8g7pz{-webkit-mask-image:linear-gradient(45deg, #333, #000);mask-image:linear-gradient(45deg, #333, #000);}"
  ];
  [@css
    ".css-ffjmba{-webkit-mask-image:url(\"image.png\");mask-image:url(\"image.png\");}"
  ];
  [@css ".css-cvcoi2{-webkit-mask-mode:alpha;mask-mode:alpha;}"];
  [@css ".css-r1dqyq{-webkit-mask-mode:luminance;mask-mode:luminance;}"];
  [@css ".css-1blywfj{-webkit-mask-mode:match-source;mask-mode:match-source;}"];
  [@css ".css-1uiqhx3{-webkit-mask-repeat:repeat-x;mask-repeat:repeat-x;}"];
  [@css ".css-1xf7u7m{-webkit-mask-repeat:repeat-y;mask-repeat:repeat-y;}"];
  [@css ".css-1mlu1yj{-webkit-mask-repeat:repeat;mask-repeat:repeat;}"];
  [@css ".css-1lmffl3{-webkit-mask-repeat:space;mask-repeat:space;}"];
  [@css ".css-1dhqbj0{-webkit-mask-repeat:round;mask-repeat:round;}"];
  [@css ".css-1gts0lu{-webkit-mask-repeat:no-repeat;mask-repeat:no-repeat;}"];
  [@css
    ".css-dozzta{-webkit-mask-repeat:repeat repeat;mask-repeat:repeat repeat;}"
  ];
  [@css
    ".css-1k4zrja{-webkit-mask-repeat:space repeat;mask-repeat:space repeat;}"
  ];
  [@css
    ".css-1kaklxj{-webkit-mask-repeat:round repeat;mask-repeat:round repeat;}"
  ];
  [@css
    ".css-17dfzl5{-webkit-mask-repeat:no-repeat repeat;mask-repeat:no-repeat repeat;}"
  ];
  [@css
    ".css-9tnxcy{-webkit-mask-repeat:repeat space;mask-repeat:repeat space;}"
  ];
  [@css
    ".css-1ksjisi{-webkit-mask-repeat:space space;mask-repeat:space space;}"
  ];
  [@css
    ".css-1f3o7en{-webkit-mask-repeat:round space;mask-repeat:round space;}"
  ];
  [@css
    ".css-vdqxrt{-webkit-mask-repeat:no-repeat space;mask-repeat:no-repeat space;}"
  ];
  [@css
    ".css-88t02n{-webkit-mask-repeat:repeat round;mask-repeat:repeat round;}"
  ];
  [@css
    ".css-1abdqcy{-webkit-mask-repeat:space round;mask-repeat:space round;}"
  ];
  [@css ".css-kil7oa{-webkit-mask-repeat:round round;mask-repeat:round round;}"];
  [@css
    ".css-1u5wsmn{-webkit-mask-repeat:no-repeat round;mask-repeat:no-repeat round;}"
  ];
  [@css
    ".css-14znd78{-webkit-mask-repeat:repeat no-repeat;mask-repeat:repeat no-repeat;}"
  ];
  [@css
    ".css-1x90uig{-webkit-mask-repeat:space no-repeat;mask-repeat:space no-repeat;}"
  ];
  [@css
    ".css-xlnpgf{-webkit-mask-repeat:round no-repeat;mask-repeat:round no-repeat;}"
  ];
  [@css
    ".css-fuq12g{-webkit-mask-repeat:no-repeat no-repeat;mask-repeat:no-repeat no-repeat;}"
  ];
  [@css ".css-13gr2lv{-webkit-mask-position:center;mask-position:center;}"];
  [@css
    ".css-70s9bo{-webkit-mask-position:center center;mask-position:center center;}"
  ];
  [@css ".css-1q4x1ax{-webkit-mask-position:left 50%;mask-position:left 50%;}"];
  [@css
    ".css-i3n3d1{-webkit-mask-position:bottom 10px right 20px;mask-position:bottom 10px right 20px;}"
  ];
  [@css
    ".css-u9xl8z{-webkit-mask-position:1rem 1rem, center;mask-position:1rem 1rem, center;}"
  ];
  [@css ".css-1con9vu{-webkit-mask-clip:border-box;mask-clip:border-box;}"];
  [@css ".css-175uuau{-webkit-mask-clip:padding-box;mask-clip:padding-box;}"];
  [@css ".css-5dk27p{-webkit-mask-clip:content-box;mask-clip:content-box;}"];
  [@css ".css-91tick{-webkit-mask-clip:margin-box;mask-clip:margin-box;}"];
  [@css ".css-eskxem{-webkit-mask-clip:fill-box;mask-clip:fill-box;}"];
  [@css ".css-u5b0pa{-webkit-mask-clip:stroke-box;mask-clip:stroke-box;}"];
  [@css ".css-pgfdwx{-webkit-mask-clip:view-box;mask-clip:view-box;}"];
  [@css ".css-1xk2a3t{-webkit-mask-clip:no-clip;mask-clip:no-clip;}"];
  [@css ".css-v7lcqt{-webkit-mask-origin:border-box;mask-origin:border-box;}"];
  [@css ".css-1jxwia{-webkit-mask-origin:padding-box;mask-origin:padding-box;}"];
  [@css
    ".css-16223jx{-webkit-mask-origin:content-box;mask-origin:content-box;}"
  ];
  [@css ".css-1lz3bbg{-webkit-mask-origin:margin-box;mask-origin:margin-box;}"];
  [@css ".css-1e2yc43{-webkit-mask-origin:fill-box;mask-origin:fill-box;}"];
  [@css ".css-1afnma9{-webkit-mask-origin:stroke-box;mask-origin:stroke-box;}"];
  [@css ".css-14fqntn{-webkit-mask-origin:view-box;mask-origin:view-box;}"];
  [@css ".css-164nan1{-webkit-mask-size:auto;mask-size:auto;}"];
  [@css ".css-1mnz9ta{-webkit-mask-size:10px;mask-size:10px;}"];
  [@css ".css-3v8qa5{-webkit-mask-size:cover;mask-size:cover;}"];
  [@css ".css-1jha58q{-webkit-mask-size:contain;mask-size:contain;}"];
  [@css ".css-qjwgad{-webkit-mask-size:50%;mask-size:50%;}"];
  [@css ".css-c421vb{-webkit-mask-size:10px auto;mask-size:10px auto;}"];
  [@css ".css-72dpws{-webkit-mask-size:auto 10%;mask-size:auto 10%;}"];
  [@css ".css-nbodu9{-webkit-mask-size:50em 50%;mask-size:50em 50%;}"];
  [@css ".css-den6ea{-webkit-mask-composite:add;mask-composite:add;}"];
  [@css
    ".css-1n3p9od{-webkit-mask-composite:subtract;mask-composite:subtract;}"
  ];
  [@css
    ".css-1ujutud{-webkit-mask-composite:intersect;mask-composite:intersect;}"
  ];
  [@css ".css-ytt96f{-webkit-mask-composite:exclude;mask-composite:exclude;}"];
  [@css ".css-mmc5m9{-webkit-mask:top;mask:top;}"];
  [@css ".css-xqs1rx{-webkit-mask:space;mask:space;}"];
  [@css
    ".css-1ikotxu{-webkit-mask:url(\"image.png\");mask:url(\"image.png\");}"
  ];
  [@css
    ".css-ww2yst{-webkit-mask:url(\"image.png\") luminance;mask:url(\"image.png\") luminance;}"
  ];
  [@css
    ".css-1kxb83a{-webkit-mask:url(\"image.png\") luminance top space;mask:url(\"image.png\") luminance top space;}"
  ];
  [@css ".css-cc678q{mask-border-source:none;}"];
  [@css ".css-2ifdxo{mask-border-source:url(\"image.png\");}"];
  [@css ".css-vn5nhy{mask-border-slice:0 fill;}"];
  [@css ".css-1uwmam{mask-border-slice:50% fill;}"];
  [@css ".css-19i42tb{mask-border-slice:1.1 fill;}"];
  [@css ".css-1r00kz3{mask-border-slice:0 1 fill;}"];
  [@css ".css-u6ddf4{mask-border-slice:0 1 2 fill;}"];
  [@css ".css-6v5o94{mask-border-slice:0 1 2 3 fill;}"];
  [@css ".css-1azrxkl{mask-border-width:auto;}"];
  [@css ".css-1jyt7u1{mask-border-width:10px;}"];
  [@css ".css-1a2xowy{mask-border-width:50%;}"];
  [@css ".css-1rmj1ew{mask-border-width:1;}"];
  [@css ".css-15jlq8h{mask-border-width:auto 1;}"];
  [@css ".css-3lhmnm{mask-border-width:auto 1 50%;}"];
  [@css ".css-i1c0yq{mask-border-width:auto 1 50% 1.1;}"];
  [@css ".css-1e5d1ah{mask-border-outset:0;}"];
  [@css ".css-cnsin0{mask-border-outset:1.1;}"];
  [@css ".css-1upwrer{mask-border-outset:0 1;}"];
  [@css ".css-1y1w3rw{mask-border-outset:0 1 2;}"];
  [@css ".css-11h07e2{mask-border-outset:0 1 2 3;}"];
  [@css ".css-gv6y2e{mask-border-repeat:stretch;}"];
  [@css ".css-rgh260{mask-border-repeat:repeat;}"];
  [@css ".css-1nv0v7n{mask-border-repeat:round;}"];
  [@css ".css-9vby3y{mask-border-repeat:space;}"];
  [@css ".css-m0io7y{mask-border-repeat:stretch stretch;}"];
  [@css ".css-hfv002{mask-border-repeat:repeat stretch;}"];
  [@css ".css-v1ghcp{mask-border-repeat:round stretch;}"];
  [@css ".css-1mdyec1{mask-border-repeat:space stretch;}"];
  [@css ".css-11nks4h{mask-border-repeat:stretch repeat;}"];
  [@css ".css-995qlw{mask-border-repeat:repeat repeat;}"];
  [@css ".css-145xt2z{mask-border-repeat:round repeat;}"];
  [@css ".css-p5unw6{mask-border-repeat:space repeat;}"];
  [@css ".css-1qdqhid{mask-border-repeat:stretch round;}"];
  [@css ".css-idtt4o{mask-border-repeat:repeat round;}"];
  [@css ".css-1f47kc8{mask-border-repeat:round round;}"];
  [@css ".css-19603de{mask-border-repeat:space round;}"];
  [@css ".css-ckqj01{mask-border-repeat:stretch space;}"];
  [@css ".css-16uukvp{mask-border-repeat:repeat space;}"];
  [@css ".css-4hj38m{mask-border-repeat:round space;}"];
  [@css ".css-18rgkoc{mask-border-repeat:space space;}"];
  [@css ".css-rmc72i{mask-border:url(\"image.png\");}"];
  [@css ".css-g4i3x2{mask-type:luminance;}"];
  [@css ".css-id3ibb{mask-type:alpha;}"];
  [@css.classes
    [
      ("css-ng9xqy", 0, "input.re:1"),
      ("css-rq9m40", 1, "input.re:2"),
      ("css-1yucbio", 2, "input.re:3"),
      ("css-eu7p2t", 3, "input.re:4"),
      ("css-1vg3x7i", 4, "input.re:5"),
      ("css-1x0c4mv", 5, "input.re:6"),
      ("css-rpanql", 6, "input.re:7"),
      ("css-fhz9lt", 7, "input.re:8"),
      ("css-zywm7h", 8, "input.re:9"),
      ("css-2i862o", 9, "input.re:10"),
      ("css-8hll1o", 10, "input.re:11"),
      ("css-f7pdbw", 11, "input.re:12"),
      ("css-14l3gqw", 12, "input.re:13"),
      ("css-eeqcvh", 13, "input.re:14"),
      ("css-1wr9eui", 14, "input.re:15"),
      ("css-k8eup1", 15, "input.re:16"),
      ("css-1s04zib", 16, "input.re:17"),
      ("css-o8g7pz", 17, "input.re:18"),
      ("css-ffjmba", 18, "input.re:19"),
      ("css-cvcoi2", 19, "input.re:20"),
      ("css-r1dqyq", 20, "input.re:21"),
      ("css-1blywfj", 21, "input.re:22"),
      ("css-1uiqhx3", 22, "input.re:23"),
      ("css-1xf7u7m", 23, "input.re:24"),
      ("css-1mlu1yj", 24, "input.re:25"),
      ("css-1lmffl3", 25, "input.re:26"),
      ("css-1dhqbj0", 26, "input.re:27"),
      ("css-1gts0lu", 27, "input.re:28"),
      ("css-dozzta", 28, "input.re:29"),
      ("css-1k4zrja", 29, "input.re:30"),
      ("css-1kaklxj", 30, "input.re:31"),
      ("css-17dfzl5", 31, "input.re:32"),
      ("css-9tnxcy", 32, "input.re:33"),
      ("css-1ksjisi", 33, "input.re:34"),
      ("css-1f3o7en", 34, "input.re:35"),
      ("css-vdqxrt", 35, "input.re:36"),
      ("css-88t02n", 36, "input.re:37"),
      ("css-1abdqcy", 37, "input.re:38"),
      ("css-kil7oa", 38, "input.re:39"),
      ("css-1u5wsmn", 39, "input.re:40"),
      ("css-14znd78", 40, "input.re:41"),
      ("css-1x90uig", 41, "input.re:42"),
      ("css-xlnpgf", 42, "input.re:43"),
      ("css-fuq12g", 43, "input.re:44"),
      ("css-13gr2lv", 44, "input.re:45"),
      ("css-70s9bo", 45, "input.re:46"),
      ("css-1q4x1ax", 46, "input.re:47"),
      ("css-i3n3d1", 47, "input.re:48"),
      ("css-u9xl8z", 48, "input.re:49"),
      ("css-1con9vu", 49, "input.re:50"),
      ("css-175uuau", 50, "input.re:51"),
      ("css-5dk27p", 51, "input.re:52"),
      ("css-91tick", 52, "input.re:53"),
      ("css-eskxem", 53, "input.re:54"),
      ("css-u5b0pa", 54, "input.re:55"),
      ("css-pgfdwx", 55, "input.re:56"),
      ("css-1xk2a3t", 56, "input.re:57"),
      ("css-v7lcqt", 57, "input.re:58"),
      ("css-1jxwia", 58, "input.re:59"),
      ("css-16223jx", 59, "input.re:60"),
      ("css-1lz3bbg", 60, "input.re:61"),
      ("css-1e2yc43", 61, "input.re:62"),
      ("css-1afnma9", 62, "input.re:63"),
      ("css-14fqntn", 63, "input.re:64"),
      ("css-164nan1", 64, "input.re:65"),
      ("css-1mnz9ta", 65, "input.re:66"),
      ("css-3v8qa5", 66, "input.re:67"),
      ("css-1jha58q", 67, "input.re:68"),
      ("css-qjwgad", 68, "input.re:70"),
      ("css-c421vb", 69, "input.re:71"),
      ("css-72dpws", 70, "input.re:72"),
      ("css-nbodu9", 71, "input.re:73"),
      ("css-den6ea", 72, "input.re:74"),
      ("css-1n3p9od", 73, "input.re:75"),
      ("css-1ujutud", 74, "input.re:76"),
      ("css-ytt96f", 75, "input.re:77"),
      ("css-mmc5m9", 76, "input.re:78"),
      ("css-xqs1rx", 77, "input.re:79"),
      ("css-1ikotxu", 78, "input.re:80"),
      ("css-ww2yst", 79, "input.re:81"),
      ("css-1kxb83a", 80, "input.re:82"),
      ("css-cc678q", 81, "input.re:83"),
      ("css-2ifdxo", 82, "input.re:84"),
      ("css-vn5nhy", 83, "input.re:85"),
      ("css-1uwmam", 84, "input.re:86"),
      ("css-19i42tb", 85, "input.re:87"),
      ("css-1r00kz3", 86, "input.re:88"),
      ("css-u6ddf4", 87, "input.re:89"),
      ("css-6v5o94", 88, "input.re:90"),
      ("css-1azrxkl", 89, "input.re:91"),
      ("css-1jyt7u1", 90, "input.re:92"),
      ("css-1a2xowy", 91, "input.re:93"),
      ("css-1rmj1ew", 92, "input.re:94"),
      ("css-15jlq8h", 93, "input.re:96"),
      ("css-3lhmnm", 94, "input.re:97"),
      ("css-i1c0yq", 95, "input.re:98"),
      ("css-1e5d1ah", 96, "input.re:99"),
      ("css-cnsin0", 97, "input.re:100"),
      ("css-1upwrer", 98, "input.re:101"),
      ("css-1y1w3rw", 99, "input.re:102"),
      ("css-11h07e2", 100, "input.re:103"),
      ("css-gv6y2e", 101, "input.re:104"),
      ("css-rgh260", 102, "input.re:105"),
      ("css-1nv0v7n", 103, "input.re:106"),
      ("css-9vby3y", 104, "input.re:107"),
      ("css-m0io7y", 105, "input.re:108"),
      ("css-hfv002", 106, "input.re:109"),
      ("css-v1ghcp", 107, "input.re:110"),
      ("css-1mdyec1", 108, "input.re:111"),
      ("css-11nks4h", 109, "input.re:112"),
      ("css-995qlw", 110, "input.re:113"),
      ("css-145xt2z", 111, "input.re:114"),
      ("css-p5unw6", 112, "input.re:115"),
      ("css-1qdqhid", 113, "input.re:116"),
      ("css-idtt4o", 114, "input.re:117"),
      ("css-1f47kc8", 115, "input.re:118"),
      ("css-19603de", 116, "input.re:119"),
      ("css-ckqj01", 117, "input.re:120"),
      ("css-16uukvp", 118, "input.re:121"),
      ("css-4hj38m", 119, "input.re:122"),
      ("css-18rgkoc", 120, "input.re:123"),
      ("css-rmc72i", 121, "input.re:124"),
      ("css-g4i3x2", 122, "input.re:125"),
      ("css-id3ibb", 123, "input.re:126"),
    ]
  ];
  CSS.make("css-ng9xqy", []);
  CSS.make("css-rq9m40", []);
  CSS.make("css-1yucbio", []);
  CSS.make("css-eu7p2t", []);
  CSS.make("css-1vg3x7i", []);
  CSS.make("css-1x0c4mv", []);
  CSS.make("css-rpanql", []);
  CSS.make("css-fhz9lt", []);
  CSS.make("css-zywm7h", []);
  CSS.make("css-2i862o", []);
  CSS.make("css-8hll1o", []);
  CSS.make("css-f7pdbw", []);
  CSS.make("css-14l3gqw", []);
  CSS.make("css-eeqcvh", []);
  CSS.make("css-1wr9eui", []);
  CSS.make("css-k8eup1", []);
  CSS.make("css-1s04zib", []);
  CSS.make("css-o8g7pz", []);
  CSS.make("css-ffjmba", []);
  CSS.make("css-cvcoi2", []);
  CSS.make("css-r1dqyq", []);
  CSS.make("css-1blywfj", []);
  CSS.make("css-1uiqhx3", []);
  CSS.make("css-1xf7u7m", []);
  CSS.make("css-1mlu1yj", []);
  CSS.make("css-1lmffl3", []);
  CSS.make("css-1dhqbj0", []);
  CSS.make("css-1gts0lu", []);
  CSS.make("css-dozzta", []);
  CSS.make("css-1k4zrja", []);
  CSS.make("css-1kaklxj", []);
  CSS.make("css-17dfzl5", []);
  CSS.make("css-9tnxcy", []);
  CSS.make("css-1ksjisi", []);
  CSS.make("css-1f3o7en", []);
  CSS.make("css-vdqxrt", []);
  CSS.make("css-88t02n", []);
  CSS.make("css-1abdqcy", []);
  CSS.make("css-kil7oa", []);
  CSS.make("css-1u5wsmn", []);
  CSS.make("css-14znd78", []);
  CSS.make("css-1x90uig", []);
  CSS.make("css-xlnpgf", []);
  CSS.make("css-fuq12g", []);
  CSS.make("css-13gr2lv", []);
  CSS.make("css-70s9bo", []);
  CSS.make("css-1q4x1ax", []);
  CSS.make("css-i3n3d1", []);
  CSS.make("css-u9xl8z", []);
  CSS.make("css-1con9vu", []);
  CSS.make("css-175uuau", []);
  CSS.make("css-5dk27p", []);
  CSS.make("css-91tick", []);
  CSS.make("css-eskxem", []);
  CSS.make("css-u5b0pa", []);
  CSS.make("css-pgfdwx", []);
  CSS.make("css-1xk2a3t", []);
  CSS.make("css-v7lcqt", []);
  CSS.make("css-1jxwia", []);
  CSS.make("css-16223jx", []);
  CSS.make("css-1lz3bbg", []);
  CSS.make("css-1e2yc43", []);
  CSS.make("css-1afnma9", []);
  CSS.make("css-14fqntn", []);
  CSS.make("css-164nan1", []);
  CSS.make("css-1mnz9ta", []);
  CSS.make("css-3v8qa5", []);
  CSS.make("css-1jha58q", []);
  CSS.make("css-1mnz9ta", []);
  CSS.make("css-qjwgad", []);
  CSS.make("css-c421vb", []);
  CSS.make("css-72dpws", []);
  CSS.make("css-nbodu9", []);
  CSS.make("css-den6ea", []);
  CSS.make("css-1n3p9od", []);
  CSS.make("css-1ujutud", []);
  CSS.make("css-ytt96f", []);
  CSS.make("css-mmc5m9", []);
  CSS.make("css-xqs1rx", []);
  CSS.make("css-1ikotxu", []);
  CSS.make("css-ww2yst", []);
  CSS.make("css-1kxb83a", []);
  CSS.make("css-cc678q", []);
  CSS.make("css-2ifdxo", []);
  CSS.make("css-vn5nhy", []);
  CSS.make("css-1uwmam", []);
  CSS.make("css-19i42tb", []);
  CSS.make("css-1r00kz3", []);
  CSS.make("css-u6ddf4", []);
  CSS.make("css-6v5o94", []);
  CSS.make("css-1azrxkl", []);
  CSS.make("css-1jyt7u1", []);
  CSS.make("css-1a2xowy", []);
  CSS.make("css-1rmj1ew", []);
  CSS.make("css-1rmj1ew", []);
  CSS.make("css-15jlq8h", []);
  CSS.make("css-3lhmnm", []);
  CSS.make("css-i1c0yq", []);
  CSS.make("css-1e5d1ah", []);
  CSS.make("css-cnsin0", []);
  CSS.make("css-1upwrer", []);
  CSS.make("css-1y1w3rw", []);
  CSS.make("css-11h07e2", []);
  CSS.make("css-gv6y2e", []);
  CSS.make("css-rgh260", []);
  CSS.make("css-1nv0v7n", []);
  CSS.make("css-9vby3y", []);
  CSS.make("css-m0io7y", []);
  CSS.make("css-hfv002", []);
  CSS.make("css-v1ghcp", []);
  CSS.make("css-1mdyec1", []);
  CSS.make("css-11nks4h", []);
  CSS.make("css-995qlw", []);
  CSS.make("css-145xt2z", []);
  CSS.make("css-p5unw6", []);
  CSS.make("css-1qdqhid", []);
  CSS.make("css-idtt4o", []);
  CSS.make("css-1f47kc8", []);
  CSS.make("css-19603de", []);
  CSS.make("css-ckqj01", []);
  CSS.make("css-16uukvp", []);
  CSS.make("css-4hj38m", []);
  CSS.make("css-18rgkoc", []);
  CSS.make("css-rmc72i", []);
  CSS.make("css-g4i3x2", []);
  CSS.make("css-id3ibb", []);

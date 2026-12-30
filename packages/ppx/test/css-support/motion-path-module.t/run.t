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
  [@css ".css-hdystb{offset:none;}"];
  [@css ".css-19xqc4z{offset:auto;}"];
  [@css ".css-1x3b6n2{offset:center;}"];
  [@css ".css-k4k77a{offset:200px 100px;}"];
  [@css ".css-1ntd4q8{offset:margin-box;}"];
  [@css ".css-1cudqhl{offset:border-box;}"];
  [@css ".css-1gzzw5g{offset:padding-box;}"];
  [@css ".css-vhexz5{offset:content-box;}"];
  [@css ".css-1a4ylel{offset:fill-box;}"];
  [@css ".css-3ibbrc{offset:stroke-box;}"];
  [@css ".css-1ee38hn{offset:view-box;}"];
  [@css ".css-1vm9w3{offset:path(\"M 20 20 H 80 V 30\");}"];
  [@css ".css-pawju0{offset:url(\"image.png\");}"];
  [@css ".css-n0dqan{offset:ray(45deg closest-side);}"];
  [@css ".css-1re3pq7{offset:ray(45deg closest-side) 10%;}"];
  [@css ".css-p97uvt{offset:ray(45deg closest-side) 10% reverse;}"];
  [@css ".css-rlzpbc{offset:ray(45deg closest-side) reverse 10%;}"];
  [@css ".css-89ta80{offset:auto / center;}"];
  [@css ".css-1ah2n9a{offset:center / 200px 100px;}"];
  [@css ".css-811gni{offset:ray(45deg closest-side) / 200px 100px;}"];
  [@css ".css-1ku13w8{offset-path:none;}"];
  [@css ".css-d7xvcr{offset-path:ray(45deg closest-side);}"];
  [@css ".css-h7e3ub{offset-path:ray(45deg farthest-side);}"];
  [@css ".css-4qn287{offset-path:ray(45deg closest-corner);}"];
  [@css ".css-18vtdm8{offset-path:ray(45deg farthest-corner);}"];
  [@css ".css-1okdsv{offset-path:ray(100grad closest-side contain);}"];
  [@css ".css-1q3251a{offset-path:margin-box;}"];
  [@css ".css-ihsil6{offset-path:border-box;}"];
  [@css ".css-5yjx0e{offset-path:padding-box;}"];
  [@css ".css-16h7nbp{offset-path:content-box;}"];
  [@css ".css-15q858y{offset-path:fill-box;}"];
  [@css ".css-l252gj{offset-path:stroke-box;}"];
  [@css ".css-24azia{offset-path:view-box;}"];
  [@css ".css-1rf5eed{offset-path:circle(60%) margin-box;}"];
  [@css ".css-1ief1xm{offset-distance:10%;}"];
  [@css ".css-uj354h{offset-position:auto;}"];
  [@css ".css-laqfsd{offset-position:200px;}"];
  [@css ".css-12du2q0{offset-position:200px 100px;}"];
  [@css ".css-1fxkzoo{offset-position:center;}"];
  [@css ".css-1xyti5e{offset-anchor:auto;}"];
  [@css ".css-m6i03z{offset-anchor:200px;}"];
  [@css ".css-13nezv7{offset-anchor:200px 100px;}"];
  [@css ".css-13uy7td{offset-anchor:center;}"];
  [@css ".css-1vujy20{offset-rotate:auto;}"];
  [@css ".css-11pfqf2{offset-rotate:0deg;}"];
  [@css ".css-5aa285{offset-rotate:reverse;}"];
  [@css ".css-1ojh5r8{offset-rotate:-45deg;}"];
  [@css ".css-dg6cw8{offset-rotate:auto 180deg;}"];
  [@css ".css-hohfwt{offset-rotate:reverse 45deg;}"];
  [@css ".css-ssezjr{offset-rotate:2turn reverse;}"];
  [@css.classes
    [
      ("css-hdystb", 0, "input.re:2"),
      ("css-19xqc4z", 1, "input.re:3"),
      ("css-1x3b6n2", 2, "input.re:4"),
      ("css-k4k77a", 3, "input.re:5"),
      ("css-1ntd4q8", 4, "input.re:9"),
      ("css-1cudqhl", 5, "input.re:10"),
      ("css-1gzzw5g", 6, "input.re:11"),
      ("css-vhexz5", 7, "input.re:12"),
      ("css-1a4ylel", 8, "input.re:13"),
      ("css-3ibbrc", 9, "input.re:14"),
      ("css-1ee38hn", 10, "input.re:15"),
      ("css-1vm9w3", 11, "input.re:17"),
      ("css-pawju0", 12, "input.re:18"),
      ("css-n0dqan", 13, "input.re:19"),
      ("css-1re3pq7", 14, "input.re:20"),
      ("css-p97uvt", 15, "input.re:21"),
      ("css-rlzpbc", 16, "input.re:26"),
      ("css-89ta80", 17, "input.re:35"),
      ("css-1ah2n9a", 18, "input.re:36"),
      ("css-811gni", 19, "input.re:37"),
      ("css-1ku13w8", 20, "input.re:53"),
      ("css-d7xvcr", 21, "input.re:54"),
      ("css-h7e3ub", 22, "input.re:55"),
      ("css-4qn287", 23, "input.re:56"),
      ("css-18vtdm8", 24, "input.re:57"),
      ("css-1okdsv", 25, "input.re:60"),
      ("css-1q3251a", 26, "input.re:65"),
      ("css-ihsil6", 27, "input.re:66"),
      ("css-5yjx0e", 28, "input.re:67"),
      ("css-16h7nbp", 29, "input.re:68"),
      ("css-15q858y", 30, "input.re:69"),
      ("css-l252gj", 31, "input.re:70"),
      ("css-24azia", 32, "input.re:71"),
      ("css-1rf5eed", 33, "input.re:72"),
      ("css-1ief1xm", 34, "input.re:77"),
      ("css-uj354h", 35, "input.re:78"),
      ("css-laqfsd", 36, "input.re:79"),
      ("css-12du2q0", 37, "input.re:80"),
      ("css-1fxkzoo", 38, "input.re:81"),
      ("css-1xyti5e", 39, "input.re:82"),
      ("css-m6i03z", 40, "input.re:83"),
      ("css-13nezv7", 41, "input.re:84"),
      ("css-13uy7td", 42, "input.re:85"),
      ("css-1vujy20", 43, "input.re:86"),
      ("css-11pfqf2", 44, "input.re:87"),
      ("css-5aa285", 45, "input.re:88"),
      ("css-1ojh5r8", 46, "input.re:89"),
      ("css-dg6cw8", 47, "input.re:90"),
      ("css-hohfwt", 48, "input.re:91"),
      ("css-ssezjr", 49, "input.re:92"),
    ]
  ];
  
  CSS.make("css-hdystb", []);
  CSS.make("css-19xqc4z", []);
  CSS.make("css-1x3b6n2", []);
  CSS.make("css-k4k77a", []);
  
  CSS.make("css-1ntd4q8", []);
  CSS.make("css-1cudqhl", []);
  CSS.make("css-1gzzw5g", []);
  CSS.make("css-vhexz5", []);
  CSS.make("css-1a4ylel", []);
  CSS.make("css-3ibbrc", []);
  CSS.make("css-1ee38hn", []);
  
  CSS.make("css-1vm9w3", []);
  CSS.make("css-pawju0", []);
  CSS.make("css-n0dqan", []);
  CSS.make("css-1re3pq7", []);
  CSS.make("css-p97uvt", []);
  
  CSS.make("css-rlzpbc", []);
  
  CSS.make("css-89ta80", []);
  CSS.make("css-1ah2n9a", []);
  CSS.make("css-811gni", []);
  
  CSS.make("css-1ku13w8", []);
  CSS.make("css-d7xvcr", []);
  CSS.make("css-h7e3ub", []);
  CSS.make("css-4qn287", []);
  CSS.make("css-18vtdm8", []);
  
  CSS.make("css-1okdsv", []);
  
  CSS.make("css-1q3251a", []);
  CSS.make("css-ihsil6", []);
  CSS.make("css-5yjx0e", []);
  CSS.make("css-16h7nbp", []);
  CSS.make("css-15q858y", []);
  CSS.make("css-l252gj", []);
  CSS.make("css-24azia", []);
  CSS.make("css-1rf5eed", []);
  
  CSS.make("css-1ief1xm", []);
  CSS.make("css-uj354h", []);
  CSS.make("css-laqfsd", []);
  CSS.make("css-12du2q0", []);
  CSS.make("css-1fxkzoo", []);
  CSS.make("css-1xyti5e", []);
  CSS.make("css-m6i03z", []);
  CSS.make("css-13nezv7", []);
  CSS.make("css-13uy7td", []);
  CSS.make("css-1vujy20", []);
  CSS.make("css-11pfqf2", []);
  CSS.make("css-5aa285", []);
  CSS.make("css-1ojh5r8", []);
  CSS.make("css-dg6cw8", []);
  CSS.make("css-hohfwt", []);
  CSS.make("css-ssezjr", []);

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
  [@css ".css-s7sclj{text-transform:full-width;}"];
  [@css ".css-1st1edg{text-transform:full-size-kana;}"];
  [@css ".css-y7b1ol{-moz-tab-size:4;-o-tab-size:4;tab-size:4;}"];
  [@css ".css-1vsprna{-moz-tab-size:1em;-o-tab-size:1em;tab-size:1em;}"];
  [@css ".css-k7an07{line-break:auto;}"];
  [@css ".css-1p1pd23{line-break:loose;}"];
  [@css ".css-13f1l47{line-break:normal;}"];
  [@css ".css-7x88tk{line-break:strict;}"];
  [@css ".css-13cahdj{line-break:anywhere;}"];
  [@css ".css-zgdso5{word-break:normal;}"];
  [@css ".css-1lq2gxu{word-break:keep-all;}"];
  [@css ".css-1ft8h2j{word-break:break-all;}"];
  [@css ".css-3gy2a7{white-space:break-spaces;}"];
  [@css
    ".css-1fr4rcj{-webkit-hyphens:auto;-moz-hyphens:auto;-ms-hyphens:auto;hyphens:auto;}"
  ];
  [@css
    ".css-6syhih{-webkit-hyphens:manual;-moz-hyphens:manual;-ms-hyphens:manual;hyphens:manual;}"
  ];
  [@css
    ".css-izvq0f{-webkit-hyphens:none;-moz-hyphens:none;-ms-hyphens:none;hyphens:none;}"
  ];
  [@css ".css-npddw6{overflow-wrap:normal;}"];
  [@css ".css-1itccna{overflow-wrap:break-word;}"];
  [@css ".css-d3iy0k{overflow-wrap:anywhere;}"];
  [@css ".css-l4z5js{word-wrap:normal;}"];
  [@css ".css-1xwalad{word-wrap:break-word;}"];
  [@css ".css-s9bg62{word-wrap:anywhere;}"];
  [@css ".css-1it6q38{text-align:start;}"];
  [@css ".css-dgfs7g{text-align:end;}"];
  [@css ".css-14ivk8v{text-align:left;}"];
  [@css ".css-118ciqh{text-align:right;}"];
  [@css ".css-t1q8pc{text-align:center;}"];
  [@css ".css-2oafdy{text-align:justify;}"];
  [@css ".css-1a1fiuh{text-align:match-parent;}"];
  [@css ".css-1t2wc6b{text-align:justify-all;}"];
  [@css ".css-atuhvo{text-align-all:start;}"];
  [@css ".css-1rc8f66{text-align-all:end;}"];
  [@css ".css-1y56b7w{text-align-all:left;}"];
  [@css ".css-1f4jbao{text-align-all:right;}"];
  [@css ".css-6reejt{text-align-all:center;}"];
  [@css ".css-123h6wj{text-align-all:justify;}"];
  [@css ".css-554k7j{text-align-all:match-parent;}"];
  [@css ".css-n0a3qd{text-align-last:auto;}"];
  [@css ".css-3p2yns{text-align-last:start;}"];
  [@css ".css-yysism{text-align-last:end;}"];
  [@css ".css-yoptdl{text-align-last:left;}"];
  [@css ".css-leehpp{text-align-last:right;}"];
  [@css ".css-gmw8n1{text-align-last:center;}"];
  [@css ".css-1ejo93g{text-align-last:justify;}"];
  [@css ".css-1d6ysf5{text-align-last:match-parent;}"];
  [@css ".css-1px6gfw{text-justify:auto;}"];
  [@css ".css-gm8wve{text-justify:none;}"];
  [@css ".css-x0ni51{text-justify:inter-word;}"];
  [@css ".css-1xmfz29{text-justify:inter-character;}"];
  [@css ".css-182zcyp{word-spacing:50%;}"];
  [@css ".css-1fmu7l6{text-indent:1em hanging;}"];
  [@css ".css-1es25fg{text-indent:1em each-line;}"];
  [@css ".css-5gifbk{text-indent:1em hanging each-line;}"];
  [@css ".css-oc6fqa{hanging-punctuation:none;}"];
  [@css ".css-146zd4p{hanging-punctuation:first;}"];
  [@css ".css-yskni{hanging-punctuation:last;}"];
  [@css ".css-44ynfb{hanging-punctuation:force-end;}"];
  [@css ".css-1f753ud{hanging-punctuation:allow-end;}"];
  [@css ".css-1q9isce{hanging-punctuation:first last;}"];
  [@css ".css-12s460l{hanging-punctuation:first force-end;}"];
  [@css ".css-1upd6oc{hanging-punctuation:first force-end last;}"];
  [@css ".css-jfixxb{hanging-punctuation:first allow-end last;}"];
  [@css ".css-bljo3a{text-wrap:wrap;}"];
  [@css ".css-1u70d4{text-wrap:nowrap;}"];
  [@css ".css-uc6tsq{text-wrap:balance;}"];
  [@css ".css-1dqy53j{text-wrap:stable;}"];
  [@css ".css-gb4qvc{text-wrap:pretty;}"];
  [@css ".css-1hol8z{text-wrap-mode:wrap;}"];
  [@css ".css-1whzj30{text-wrap-mode:nowrap;}"];
  [@css ".css-1tlrbzy{text-wrap-style:auto;}"];
  [@css ".css-15y1u53{text-wrap-style:balance;}"];
  [@css ".css-17srdct{text-wrap-style:stable;}"];
  [@css ".css-y71oet{text-wrap-style:pretty;}"];
  [@css ".css-ja6oyk{hyphenate-character:auto;}"];
  [@css ".css-1xftxux{hyphenate-limit-zone:1%;}"];
  [@css ".css-uz3swl{hyphenate-limit-zone:1em;}"];
  [@css ".css-eg5edm{hyphenate-limit-chars:auto;}"];
  [@css ".css-1w1qyb8{hyphenate-limit-chars:5;}"];
  [@css ".css-19p87v5{hyphenate-limit-lines:no-limit;}"];
  [@css ".css-1xsc040{hyphenate-limit-lines:2;}"];
  [@css.classes
    [
      ("css-s7sclj", 0, "input.re:2"),
      ("css-1st1edg", 1, "input.re:3"),
      ("css-y7b1ol", 2, "input.re:6"),
      ("css-1vsprna", 3, "input.re:7"),
      ("css-k7an07", 4, "input.re:8"),
      ("css-1p1pd23", 5, "input.re:9"),
      ("css-13f1l47", 6, "input.re:10"),
      ("css-7x88tk", 7, "input.re:11"),
      ("css-13cahdj", 8, "input.re:12"),
      ("css-zgdso5", 9, "input.re:13"),
      ("css-1lq2gxu", 10, "input.re:14"),
      ("css-1ft8h2j", 11, "input.re:15"),
      ("css-3gy2a7", 12, "input.re:16"),
      ("css-1fr4rcj", 13, "input.re:17"),
      ("css-6syhih", 14, "input.re:18"),
      ("css-izvq0f", 15, "input.re:19"),
      ("css-npddw6", 16, "input.re:20"),
      ("css-1itccna", 17, "input.re:21"),
      ("css-d3iy0k", 18, "input.re:22"),
      ("css-l4z5js", 19, "input.re:23"),
      ("css-1xwalad", 20, "input.re:24"),
      ("css-s9bg62", 21, "input.re:25"),
      ("css-1it6q38", 22, "input.re:26"),
      ("css-dgfs7g", 23, "input.re:27"),
      ("css-14ivk8v", 24, "input.re:28"),
      ("css-118ciqh", 25, "input.re:29"),
      ("css-t1q8pc", 26, "input.re:30"),
      ("css-2oafdy", 27, "input.re:31"),
      ("css-1a1fiuh", 28, "input.re:32"),
      ("css-1t2wc6b", 29, "input.re:33"),
      ("css-atuhvo", 30, "input.re:34"),
      ("css-1rc8f66", 31, "input.re:35"),
      ("css-1y56b7w", 32, "input.re:36"),
      ("css-1f4jbao", 33, "input.re:37"),
      ("css-6reejt", 34, "input.re:38"),
      ("css-123h6wj", 35, "input.re:39"),
      ("css-554k7j", 36, "input.re:40"),
      ("css-n0a3qd", 37, "input.re:41"),
      ("css-3p2yns", 38, "input.re:42"),
      ("css-yysism", 39, "input.re:43"),
      ("css-yoptdl", 40, "input.re:44"),
      ("css-leehpp", 41, "input.re:45"),
      ("css-gmw8n1", 42, "input.re:46"),
      ("css-1ejo93g", 43, "input.re:47"),
      ("css-1d6ysf5", 44, "input.re:48"),
      ("css-1px6gfw", 45, "input.re:49"),
      ("css-gm8wve", 46, "input.re:50"),
      ("css-x0ni51", 47, "input.re:51"),
      ("css-1xmfz29", 48, "input.re:52"),
      ("css-182zcyp", 49, "input.re:53"),
      ("css-1fmu7l6", 50, "input.re:54"),
      ("css-1es25fg", 51, "input.re:55"),
      ("css-5gifbk", 52, "input.re:56"),
      ("css-oc6fqa", 53, "input.re:57"),
      ("css-146zd4p", 54, "input.re:58"),
      ("css-yskni", 55, "input.re:59"),
      ("css-44ynfb", 56, "input.re:60"),
      ("css-1f753ud", 57, "input.re:61"),
      ("css-1q9isce", 58, "input.re:62"),
      ("css-12s460l", 59, "input.re:63"),
      ("css-1upd6oc", 60, "input.re:64"),
      ("css-jfixxb", 61, "input.re:65"),
      ("css-bljo3a", 62, "input.re:79"),
      ("css-1u70d4", 63, "input.re:80"),
      ("css-uc6tsq", 64, "input.re:81"),
      ("css-1dqy53j", 65, "input.re:82"),
      ("css-gb4qvc", 66, "input.re:83"),
      ("css-1hol8z", 67, "input.re:84"),
      ("css-1whzj30", 68, "input.re:85"),
      ("css-1tlrbzy", 69, "input.re:86"),
      ("css-15y1u53", 70, "input.re:87"),
      ("css-17srdct", 71, "input.re:88"),
      ("css-y71oet", 72, "input.re:89"),
      ("css-ja6oyk", 73, "input.re:104"),
      ("css-1xftxux", 74, "input.re:105"),
      ("css-uz3swl", 75, "input.re:106"),
      ("css-eg5edm", 76, "input.re:107"),
      ("css-1w1qyb8", 77, "input.re:108"),
      ("css-19p87v5", 78, "input.re:111"),
      ("css-1xsc040", 79, "input.re:112"),
    ]
  ];
  
  CSS.make("css-s7sclj", []);
  CSS.make("css-1st1edg", []);
  
  CSS.make("css-y7b1ol", []);
  CSS.make("css-1vsprna", []);
  CSS.make("css-k7an07", []);
  CSS.make("css-1p1pd23", []);
  CSS.make("css-13f1l47", []);
  CSS.make("css-7x88tk", []);
  CSS.make("css-13cahdj", []);
  CSS.make("css-zgdso5", []);
  CSS.make("css-1lq2gxu", []);
  CSS.make("css-1ft8h2j", []);
  CSS.make("css-3gy2a7", []);
  CSS.make("css-1fr4rcj", []);
  CSS.make("css-6syhih", []);
  CSS.make("css-izvq0f", []);
  CSS.make("css-npddw6", []);
  CSS.make("css-1itccna", []);
  CSS.make("css-d3iy0k", []);
  CSS.make("css-l4z5js", []);
  CSS.make("css-1xwalad", []);
  CSS.make("css-s9bg62", []);
  CSS.make("css-1it6q38", []);
  CSS.make("css-dgfs7g", []);
  CSS.make("css-14ivk8v", []);
  CSS.make("css-118ciqh", []);
  CSS.make("css-t1q8pc", []);
  CSS.make("css-2oafdy", []);
  CSS.make("css-1a1fiuh", []);
  CSS.make("css-1t2wc6b", []);
  CSS.make("css-atuhvo", []);
  CSS.make("css-1rc8f66", []);
  CSS.make("css-1y56b7w", []);
  CSS.make("css-1f4jbao", []);
  CSS.make("css-6reejt", []);
  CSS.make("css-123h6wj", []);
  CSS.make("css-554k7j", []);
  CSS.make("css-n0a3qd", []);
  CSS.make("css-3p2yns", []);
  CSS.make("css-yysism", []);
  CSS.make("css-yoptdl", []);
  CSS.make("css-leehpp", []);
  CSS.make("css-gmw8n1", []);
  CSS.make("css-1ejo93g", []);
  CSS.make("css-1d6ysf5", []);
  CSS.make("css-1px6gfw", []);
  CSS.make("css-gm8wve", []);
  CSS.make("css-x0ni51", []);
  CSS.make("css-1xmfz29", []);
  CSS.make("css-182zcyp", []);
  CSS.make("css-1fmu7l6", []);
  CSS.make("css-1es25fg", []);
  CSS.make("css-5gifbk", []);
  CSS.make("css-oc6fqa", []);
  CSS.make("css-146zd4p", []);
  CSS.make("css-yskni", []);
  CSS.make("css-44ynfb", []);
  CSS.make("css-1f753ud", []);
  CSS.make("css-1q9isce", []);
  CSS.make("css-12s460l", []);
  CSS.make("css-1upd6oc", []);
  CSS.make("css-jfixxb", []);
  
  CSS.make("css-bljo3a", []);
  CSS.make("css-1u70d4", []);
  CSS.make("css-uc6tsq", []);
  CSS.make("css-1dqy53j", []);
  CSS.make("css-gb4qvc", []);
  CSS.make("css-1hol8z", []);
  CSS.make("css-1whzj30", []);
  CSS.make("css-1tlrbzy", []);
  CSS.make("css-15y1u53", []);
  CSS.make("css-17srdct", []);
  CSS.make("css-y71oet", []);
  
  CSS.make("css-ja6oyk", []);
  CSS.make("css-1xftxux", []);
  CSS.make("css-uz3swl", []);
  CSS.make("css-eg5edm", []);
  CSS.make("css-1w1qyb8", []);
  
  CSS.make("css-19p87v5", []);
  CSS.make("css-1xsc040", []);

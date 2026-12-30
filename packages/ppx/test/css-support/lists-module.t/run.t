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
  [@css ".css-am0s8t{list-style-type:disclosure-closed;}"];
  [@css ".css-4tm0xf{list-style-type:disclosure-open;}"];
  [@css ".css-1qrpnwr{list-style-type:hebrew;}"];
  [@css ".css-v3tegh{list-style-type:cjk-decimal;}"];
  [@css ".css-s3774m{list-style-type:cjk-ideographic;}"];
  [@css ".css-1kpwqcn{list-style-type:hiragana;}"];
  [@css ".css-pr3e67{list-style-type:katakana;}"];
  [@css ".css-8bw2me{list-style-type:hiragana-iroha;}"];
  [@css ".css-1b307vq{list-style-type:katakana-iroha;}"];
  [@css ".css-u53td{list-style-type:japanese-informal;}"];
  [@css ".css-1bsfelr{list-style-type:japanese-formal;}"];
  [@css ".css-3i700i{list-style-type:korean-hangul-formal;}"];
  [@css ".css-1uwpudp{list-style-type:korean-hanja-informal;}"];
  [@css ".css-t507h0{list-style-type:korean-hanja-formal;}"];
  [@css ".css-y00l54{list-style-type:simp-chinese-informal;}"];
  [@css ".css-a7yw76{list-style-type:simp-chinese-formal;}"];
  [@css ".css-10bx92d{list-style-type:trad-chinese-informal;}"];
  [@css ".css-12qt0kh{list-style-type:trad-chinese-formal;}"];
  [@css ".css-8tvp49{list-style-type:cjk-heavenly-stem;}"];
  [@css ".css-wiuwdv{list-style-type:cjk-earthly-branch;}"];
  [@css ".css-1vr8983{list-style-type:arabic-indic;}"];
  [@css ".css-15fvfdk{list-style-type:persian;}"];
  [@css ".css-nba20y{list-style-type:urdu;}"];
  [@css ".css-1wka314{list-style-type:devanagari;}"];
  [@css ".css-180apth{list-style-type:gurmukhi;}"];
  [@css ".css-1yieubv{list-style-type:gujarati;}"];
  [@css ".css-1lg61bl{list-style-type:oriya;}"];
  [@css ".css-1onk7j{list-style-type:kannada;}"];
  [@css ".css-1qx474k{list-style-type:malayalam;}"];
  [@css ".css-jdlink{list-style-type:bengali;}"];
  [@css ".css-ptzub6{list-style-type:tamil;}"];
  [@css ".css-tu98i2{list-style-type:telugu;}"];
  [@css ".css-1n0mxdy{list-style-type:thai;}"];
  [@css ".css-1797g42{list-style-type:lao;}"];
  [@css ".css-v5ext5{list-style-type:myanmar;}"];
  [@css ".css-1b67urq{list-style-type:khmer;}"];
  [@css ".css-6uc1gm{list-style-type:hangul;}"];
  [@css ".css-1cf4llt{list-style-type:hangul-consonant;}"];
  [@css ".css-1rl1n1{list-style-type:ethiopic-halehame;}"];
  [@css ".css-75znra{list-style-type:ethiopic-numeric;}"];
  [@css ".css-jsafre{list-style-type:ethiopic-halehame-am;}"];
  [@css ".css-weahq0{list-style-type:ethiopic-halehame-ti-er;}"];
  [@css ".css-njyhpa{list-style-type:ethiopic-halehame-ti-et;}"];
  [@css ".css-1cdejp1{list-style-type:other-style;}"];
  [@css ".css-1l6yrqi{list-style-type:inside;}"];
  [@css ".css-16okaza{list-style-type:outside;}"];
  [@css ".css-jasnbj{list-style-type:\\32 style;}"];
  [@css ".css-4gwv2h{list-style-type:custom-counter-style;}"];
  [@css ".css-1jidavm{list-style-type:\"👍\";}"];
  [@css ".css-1q3bnp9{list-style-type:\"-\";}"];
  [@css ".css-1muvlgg{counter-reset:foo;}"];
  [@css ".css-15lrznc{counter-reset:foo 1;}"];
  [@css ".css-ia4w32{counter-reset:foo 1 bar;}"];
  [@css ".css-svie9x{counter-reset:foo 1 bar 2;}"];
  [@css ".css-zsn1wi{counter-reset:none;}"];
  [@css ".css-r6nigo{counter-set:foo;}"];
  [@css ".css-1sh0niy{counter-set:foo 1;}"];
  [@css ".css-1kibt26{counter-set:foo 1 bar;}"];
  [@css ".css-di97fs{counter-set:foo 1 bar 2;}"];
  [@css ".css-d6q7xu{counter-set:none;}"];
  [@css ".css-1uwj97v{counter-increment:foo;}"];
  [@css ".css-cbierj{counter-increment:foo 1;}"];
  [@css ".css-1487sim{counter-increment:foo 1 bar;}"];
  [@css ".css-lv2flp{counter-increment:foo 1 bar 2;}"];
  [@css ".css-1ss5kqi{counter-increment:none;}"];
  [@css.classes
    [
      ("css-am0s8t", 0, "input.re:2"),
      ("css-4tm0xf", 1, "input.re:3"),
      ("css-1qrpnwr", 2, "input.re:4"),
      ("css-v3tegh", 3, "input.re:5"),
      ("css-s3774m", 4, "input.re:6"),
      ("css-1kpwqcn", 5, "input.re:7"),
      ("css-pr3e67", 6, "input.re:8"),
      ("css-8bw2me", 7, "input.re:9"),
      ("css-1b307vq", 8, "input.re:10"),
      ("css-u53td", 9, "input.re:11"),
      ("css-1bsfelr", 10, "input.re:12"),
      ("css-3i700i", 11, "input.re:13"),
      ("css-1uwpudp", 12, "input.re:14"),
      ("css-t507h0", 13, "input.re:15"),
      ("css-y00l54", 14, "input.re:16"),
      ("css-a7yw76", 15, "input.re:17"),
      ("css-10bx92d", 16, "input.re:18"),
      ("css-12qt0kh", 17, "input.re:19"),
      ("css-8tvp49", 18, "input.re:20"),
      ("css-wiuwdv", 19, "input.re:21"),
      ("css-1vr8983", 20, "input.re:28"),
      ("css-15fvfdk", 21, "input.re:29"),
      ("css-nba20y", 22, "input.re:30"),
      ("css-1wka314", 23, "input.re:31"),
      ("css-180apth", 24, "input.re:32"),
      ("css-1yieubv", 25, "input.re:33"),
      ("css-1lg61bl", 26, "input.re:34"),
      ("css-1onk7j", 27, "input.re:35"),
      ("css-1qx474k", 28, "input.re:36"),
      ("css-jdlink", 29, "input.re:37"),
      ("css-ptzub6", 30, "input.re:38"),
      ("css-tu98i2", 31, "input.re:39"),
      ("css-1n0mxdy", 32, "input.re:40"),
      ("css-1797g42", 33, "input.re:41"),
      ("css-v5ext5", 34, "input.re:42"),
      ("css-1b67urq", 35, "input.re:43"),
      ("css-6uc1gm", 36, "input.re:44"),
      ("css-1cf4llt", 37, "input.re:45"),
      ("css-1rl1n1", 38, "input.re:46"),
      ("css-75znra", 39, "input.re:47"),
      ("css-jsafre", 40, "input.re:48"),
      ("css-weahq0", 41, "input.re:49"),
      ("css-njyhpa", 42, "input.re:50"),
      ("css-1cdejp1", 43, "input.re:51"),
      ("css-1l6yrqi", 44, "input.re:52"),
      ("css-16okaza", 45, "input.re:53"),
      ("css-jasnbj", 46, "input.re:55"),
      ("css-4gwv2h", 47, "input.re:56"),
      ("css-1jidavm", 48, "input.re:57"),
      ("css-1q3bnp9", 49, "input.re:58"),
      ("css-1muvlgg", 50, "input.re:64"),
      ("css-15lrznc", 51, "input.re:65"),
      ("css-ia4w32", 52, "input.re:66"),
      ("css-svie9x", 53, "input.re:67"),
      ("css-zsn1wi", 54, "input.re:68"),
      ("css-r6nigo", 55, "input.re:69"),
      ("css-1sh0niy", 56, "input.re:70"),
      ("css-1kibt26", 57, "input.re:71"),
      ("css-di97fs", 58, "input.re:72"),
      ("css-d6q7xu", 59, "input.re:73"),
      ("css-1uwj97v", 60, "input.re:74"),
      ("css-cbierj", 61, "input.re:75"),
      ("css-1487sim", 62, "input.re:76"),
      ("css-lv2flp", 63, "input.re:77"),
      ("css-1ss5kqi", 64, "input.re:78"),
    ]
  ];
  
  CSS.make("css-am0s8t", []);
  CSS.make("css-4tm0xf", []);
  CSS.make("css-1qrpnwr", []);
  CSS.make("css-v3tegh", []);
  CSS.make("css-s3774m", []);
  CSS.make("css-1kpwqcn", []);
  CSS.make("css-pr3e67", []);
  CSS.make("css-8bw2me", []);
  CSS.make("css-1b307vq", []);
  CSS.make("css-u53td", []);
  CSS.make("css-1bsfelr", []);
  CSS.make("css-3i700i", []);
  CSS.make("css-1uwpudp", []);
  CSS.make("css-t507h0", []);
  CSS.make("css-y00l54", []);
  CSS.make("css-a7yw76", []);
  CSS.make("css-10bx92d", []);
  CSS.make("css-12qt0kh", []);
  CSS.make("css-8tvp49", []);
  CSS.make("css-wiuwdv", []);
  CSS.make("css-10bx92d", []);
  CSS.make("css-12qt0kh", []);
  CSS.make("css-y00l54", []);
  CSS.make("css-a7yw76", []);
  CSS.make("css-u53td", []);
  CSS.make("css-1bsfelr", []);
  CSS.make("css-1vr8983", []);
  CSS.make("css-15fvfdk", []);
  CSS.make("css-nba20y", []);
  CSS.make("css-1wka314", []);
  CSS.make("css-180apth", []);
  CSS.make("css-1yieubv", []);
  CSS.make("css-1lg61bl", []);
  CSS.make("css-1onk7j", []);
  CSS.make("css-1qx474k", []);
  CSS.make("css-jdlink", []);
  CSS.make("css-ptzub6", []);
  CSS.make("css-tu98i2", []);
  CSS.make("css-1n0mxdy", []);
  CSS.make("css-1797g42", []);
  CSS.make("css-v5ext5", []);
  CSS.make("css-1b67urq", []);
  CSS.make("css-6uc1gm", []);
  CSS.make("css-1cf4llt", []);
  CSS.make("css-1rl1n1", []);
  CSS.make("css-75znra", []);
  CSS.make("css-jsafre", []);
  CSS.make("css-weahq0", []);
  CSS.make("css-njyhpa", []);
  CSS.make("css-1cdejp1", []);
  CSS.make("css-1l6yrqi", []);
  CSS.make("css-16okaza", []);
  
  CSS.make("css-jasnbj", []);
  CSS.make("css-4gwv2h", []);
  CSS.make("css-1jidavm", []);
  CSS.make("css-1q3bnp9", []);
  CSS.make("css-1q3bnp9", []);
  
  CSS.make("css-1muvlgg", []);
  CSS.make("css-15lrznc", []);
  CSS.make("css-ia4w32", []);
  CSS.make("css-svie9x", []);
  CSS.make("css-zsn1wi", []);
  CSS.make("css-r6nigo", []);
  CSS.make("css-1sh0niy", []);
  CSS.make("css-1kibt26", []);
  CSS.make("css-di97fs", []);
  CSS.make("css-d6q7xu", []);
  CSS.make("css-1uwj97v", []);
  CSS.make("css-cbierj", []);
  CSS.make("css-1487sim", []);
  CSS.make("css-lv2flp", []);
  CSS.make("css-1ss5kqi", []);

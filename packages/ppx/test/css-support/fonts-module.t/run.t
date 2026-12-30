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
  [@css "@property --584ycs{syntax:\"*\";inherits:false;}"];
  [@css "@property --48vae6{syntax:\"*\";inherits:false;}"];
  [@css "@property --1o35tex{syntax:\"*\";inherits:false;}"];
  [@css ".css-oh7i91{font-family:\"Inter Semi Bold\";}"];
  [@css ".css-rnilhq{font-family:var(--584ycs);}"];
  [@css ".css-1b3u7tj{font-family:Inter;}"];
  [@css ".css-tyiljo{font-family:var(--48vae6);}"];
  [@css ".css-8dae1r{font-family:Inter, Sans;}"];
  [@css ".css-1ovsc3z{font-family:Inter, var(--1o35tex);}"];
  [@css ".css-1lmo0lz{font-family:\"Gill Sans Extrabold\", sans-serif;}"];
  [@css ".css-1l916l3{font-synthesis-weight:none;}"];
  [@css ".css-10609m6{font-synthesis-style:auto;}"];
  [@css ".css-1e7a27f{font-synthesis-small-caps:none;}"];
  [@css ".css-1lt7dq3{font-synthesis-position:auto;}"];
  [@css ".css-6ie3rx{font-size:xxx-large;}"];
  [@css ".css-1ucmt6r{font-variant:none;}"];
  [@css ".css-csbvj9{font-variant:normal;}"];
  [@css ".css-1f94bj8{font-variant:all-petite-caps;}"];
  [@css ".css-ceaykw{font-variant:historical-forms;}"];
  [@css ".css-oiodk8{font-variant:super;}"];
  [@css ".css-uhnqka{font-variant:sub lining-nums contextual ruby;}"];
  [@css ".css-jfdr6v{font-variant:annotation(circled);}"];
  [@css
    ".css-kd1dky{font-variant:discretionary-ligatures character-variant(leo-B, leo-M, leo-N, leo-T, leo-U);}"
  ];
  [@css ".css-ukptwm{font-variant-alternates:normal;}"];
  [@css ".css-r7f7wb{font-variant-alternates:historical-forms;}"];
  [@css ".css-w8l4m8{font-variant-alternates:styleset(ss01);}"];
  [@css
    ".css-nq87or{font-variant-alternates:styleset(stacked-g, geometric-m);}"
  ];
  [@css ".css-g3n7n5{font-variant-alternates:character-variant(cv02);}"];
  [@css
    ".css-1w82qi8{font-variant-alternates:character-variant(beta-3, gamma);}"
  ];
  [@css ".css-1lf4zhd{font-variant-alternates:swash(flowing);}"];
  [@css ".css-9wkllz{font-variant-alternates:ornaments(leaves);}"];
  [@css ".css-1p8pftp{font-variant-alternates:annotation(blocky);}"];
  [@css ".css-5q41zz{font-feature-settings:normal;}"];
  [@css ".css-136qo0e{font-feature-settings:\"swsh\" 2;}"];
  [@css ".css-zy3rdz{font-language-override:normal;}"];
  [@css ".css-fp4tdr{font-language-override:\"SRB\";}"];
  [@css ".css-8kqpbi{font-weight:1;}"];
  [@css ".css-17p3xy3{font-weight:90;}"];
  [@css ".css-1j9w87{font-weight:750;}"];
  [@css ".css-1f6eo4u{font-weight:1000;}"];
  [@css ".css-18gqzup{font-style:oblique 15deg;}"];
  [@css ".css-1va45ak{font-style:oblique -15deg;}"];
  [@css ".css-1iqv85m{font-style:oblique 0deg;}"];
  [@css ".css-1fkveo4{font-optical-sizing:none;}"];
  [@css ".css-11w19nm{font-optical-sizing:auto;}"];
  [@css ".css-1o6gaui{font-palette:normal;}"];
  [@css ".css-1whm9u0{font-palette:light;}"];
  [@css ".css-1rqj4xe{font-palette:dark;}"];
  [@css ".css-1fgc2vw{font-variant-emoji:normal;}"];
  [@css ".css-7g41nu{font-variant-emoji:text;}"];
  [@css ".css-1m9863i{font-variant-emoji:emoji;}"];
  [@css ".css-phknfb{font-variant-emoji:unicode;}"];
  [@css ".css-1b65wjg{font-stretch:normal;}"];
  [@css ".css-19gv1hh{font-stretch:ultra-condensed;}"];
  [@css ".css-j4w9uk{font-stretch:extra-condensed;}"];
  [@css ".css-123wbh4{font-stretch:condensed;}"];
  [@css ".css-1vs7gtb{font-stretch:semi-condensed;}"];
  [@css ".css-zehvi9{font-stretch:semi-expanded;}"];
  [@css ".css-1pyyzq7{font-stretch:expanded;}"];
  [@css ".css-vzk38y{font-stretch:extra-expanded;}"];
  [@css ".css-9uqxp7{font-stretch:ultra-expanded;}"];
  [@css ".css-75zn96{font-size-adjust:none;}"];
  [@css ".css-17dplcy{font-size-adjust:0.5;}"];
  [@css ".css-sxryde{font-synthesis:none;}"];
  [@css ".css-1hrt30e{font-synthesis:weight;}"];
  [@css ".css-9herw6{font-synthesis:style;}"];
  [@css ".css-gczuj8{font-synthesis:weight style;}"];
  [@css ".css-5jihx2{font-synthesis:style weight;}"];
  [@css ".css-1wwyio5{font-kerning:auto;}"];
  [@css ".css-14a666y{font-kerning:normal;}"];
  [@css ".css-j1c0gs{font-kerning:none;}"];
  [@css ".css-nnin11{font-variant-position:normal;}"];
  [@css ".css-hlko1m{font-variant-position:sub;}"];
  [@css ".css-13wsa78{font-variant-position:super;}"];
  [@css ".css-17tyudn{font-variant-ligatures:normal;}"];
  [@css ".css-8ah3oo{font-variant-ligatures:none;}"];
  [@css ".css-1dqp0az{font-variant-ligatures:common-ligatures;}"];
  [@css ".css-194k9cc{font-variant-ligatures:no-common-ligatures;}"];
  [@css ".css-9jejn5{font-variant-ligatures:discretionary-ligatures;}"];
  [@css ".css-1fk6pbs{font-variant-ligatures:no-discretionary-ligatures;}"];
  [@css ".css-67curd{font-variant-ligatures:historical-ligatures;}"];
  [@css ".css-1n9m639{font-variant-ligatures:no-historical-ligatures;}"];
  [@css ".css-1ft68ey{font-variant-ligatures:contextual;}"];
  [@css ".css-bd6qyi{font-variant-ligatures:no-contextual;}"];
  [@css
    ".css-1xyl9q9{font-variant-ligatures:common-ligatures discretionary-ligatures historical-ligatures contextual;}"
  ];
  [@css ".css-1bpa00x{font-variant-caps:normal;}"];
  [@css ".css-1x4lqed{font-variant-caps:small-caps;}"];
  [@css ".css-z9qcps{font-variant-caps:all-small-caps;}"];
  [@css ".css-1j4e1nh{font-variant-caps:petite-caps;}"];
  [@css ".css-1a64bd5{font-variant-caps:all-petite-caps;}"];
  [@css ".css-1ndg4se{font-variant-caps:titling-caps;}"];
  [@css ".css-15ntka4{font-variant-caps:unicase;}"];
  [@css ".css-1308bd9{font-variant-numeric:normal;}"];
  [@css ".css-8q51yg{font-variant-numeric:lining-nums;}"];
  [@css ".css-i3w42{font-variant-numeric:oldstyle-nums;}"];
  [@css ".css-1fr4rpu{font-variant-numeric:proportional-nums;}"];
  [@css ".css-ab3shi{font-variant-numeric:tabular-nums;}"];
  [@css ".css-oa9j65{font-variant-numeric:diagonal-fractions;}"];
  [@css ".css-b469lg{font-variant-numeric:stacked-fractions;}"];
  [@css ".css-150n2t{font-variant-numeric:ordinal;}"];
  [@css ".css-1f1onvp{font-variant-numeric:slashed-zero;}"];
  [@css
    ".css-a5ow9x{font-variant-numeric:lining-nums proportional-nums diagonal-fractions;}"
  ];
  [@css
    ".css-gotsiy{font-variant-numeric:oldstyle-nums tabular-nums stacked-fractions ordinal slashed-zero;}"
  ];
  [@css
    ".css-1iiphui{font-variant-numeric:slashed-zero ordinal tabular-nums stacked-fractions oldstyle-nums;}"
  ];
  [@css ".css-x0n1no{font-variant-east-asian:normal;}"];
  [@css ".css-1oe21ls{font-variant-east-asian:jis78;}"];
  [@css ".css-i0wr9y{font-variant-east-asian:jis83;}"];
  [@css ".css-i0fp48{font-variant-east-asian:jis90;}"];
  [@css ".css-1qheo6s{font-variant-east-asian:jis04;}"];
  [@css ".css-127a3cx{font-variant-east-asian:simplified;}"];
  [@css ".css-1kel8x4{font-variant-east-asian:traditional;}"];
  [@css ".css-1ydcyn7{font-variant-east-asian:full-width;}"];
  [@css ".css-1qrkkso{font-variant-east-asian:proportional-width;}"];
  [@css ".css-172cvlx{font-variant-east-asian:ruby;}"];
  [@css ".css-1fmwqcu{font-variant-east-asian:simplified full-width ruby;}"];
  [@css ".css-jkwqoo{font-feature-settings:\"c2sc\";}"];
  [@css ".css-1kris9b{font-feature-settings:\"smcp\" on;}"];
  [@css ".css-1g8k91w{font-feature-settings:\"liga\" off;}"];
  [@css ".css-erafj8{font-feature-settings:\"smcp\", \"swsh\" 2;}"];
  [@css.classes
    [
      ("css-oh7i91", 3, "input.re:13"),
      ("css-rnilhq", 4, "input.re:14"),
      ("css-1b3u7tj", 5, "input.re:15"),
      ("css-tyiljo", 6, "input.re:16"),
      ("css-8dae1r", 7, "input.re:17"),
      ("css-1ovsc3z", 8, "input.re:18"),
      ("css-1lmo0lz", 9, "input.re:19"),
      ("css-1l916l3", 10, "input.re:22"),
      ("css-10609m6", 11, "input.re:23"),
      ("css-1e7a27f", 12, "input.re:24"),
      ("css-1lt7dq3", 13, "input.re:25"),
      ("css-6ie3rx", 14, "input.re:26"),
      ("css-1ucmt6r", 15, "input.re:27"),
      ("css-csbvj9", 16, "input.re:28"),
      ("css-1f94bj8", 17, "input.re:29"),
      ("css-ceaykw", 18, "input.re:30"),
      ("css-oiodk8", 19, "input.re:31"),
      ("css-uhnqka", 20, "input.re:32"),
      ("css-jfdr6v", 21, "input.re:33"),
      ("css-kd1dky", 22, "input.re:35"),
      ("css-ukptwm", 23, "input.re:37"),
      ("css-r7f7wb", 24, "input.re:38"),
      ("css-w8l4m8", 25, "input.re:39"),
      ("css-nq87or", 26, "input.re:40"),
      ("css-g3n7n5", 27, "input.re:41"),
      ("css-1w82qi8", 28, "input.re:42"),
      ("css-1lf4zhd", 29, "input.re:43"),
      ("css-9wkllz", 30, "input.re:44"),
      ("css-1p8pftp", 31, "input.re:45"),
      ("css-5q41zz", 32, "input.re:46"),
      ("css-136qo0e", 33, "input.re:47"),
      ("css-zy3rdz", 34, "input.re:48"),
      ("css-fp4tdr", 35, "input.re:49"),
      ("css-8kqpbi", 36, "input.re:50"),
      ("css-17p3xy3", 37, "input.re:51"),
      ("css-1j9w87", 38, "input.re:52"),
      ("css-1f6eo4u", 39, "input.re:53"),
      ("css-18gqzup", 40, "input.re:54"),
      ("css-1va45ak", 41, "input.re:55"),
      ("css-1iqv85m", 42, "input.re:56"),
      ("css-1fkveo4", 43, "input.re:57"),
      ("css-11w19nm", 44, "input.re:58"),
      ("css-1o6gaui", 45, "input.re:59"),
      ("css-1whm9u0", 46, "input.re:60"),
      ("css-1rqj4xe", 47, "input.re:61"),
      ("css-1fgc2vw", 48, "input.re:62"),
      ("css-7g41nu", 49, "input.re:63"),
      ("css-1m9863i", 50, "input.re:64"),
      ("css-phknfb", 51, "input.re:65"),
      ("css-1b65wjg", 52, "input.re:68"),
      ("css-19gv1hh", 53, "input.re:69"),
      ("css-j4w9uk", 54, "input.re:70"),
      ("css-123wbh4", 55, "input.re:71"),
      ("css-1vs7gtb", 56, "input.re:72"),
      ("css-zehvi9", 57, "input.re:73"),
      ("css-1pyyzq7", 58, "input.re:74"),
      ("css-vzk38y", 59, "input.re:75"),
      ("css-9uqxp7", 60, "input.re:76"),
      ("css-75zn96", 61, "input.re:77"),
      ("css-17dplcy", 62, "input.re:78"),
      ("css-sxryde", 63, "input.re:79"),
      ("css-1hrt30e", 64, "input.re:80"),
      ("css-9herw6", 65, "input.re:81"),
      ("css-gczuj8", 66, "input.re:82"),
      ("css-5jihx2", 67, "input.re:83"),
      ("css-1wwyio5", 68, "input.re:84"),
      ("css-14a666y", 69, "input.re:85"),
      ("css-j1c0gs", 70, "input.re:86"),
      ("css-nnin11", 71, "input.re:87"),
      ("css-hlko1m", 72, "input.re:88"),
      ("css-13wsa78", 73, "input.re:89"),
      ("css-17tyudn", 74, "input.re:90"),
      ("css-8ah3oo", 75, "input.re:91"),
      ("css-1dqp0az", 76, "input.re:92"),
      ("css-194k9cc", 77, "input.re:93"),
      ("css-9jejn5", 78, "input.re:94"),
      ("css-1fk6pbs", 79, "input.re:95"),
      ("css-67curd", 80, "input.re:96"),
      ("css-1n9m639", 81, "input.re:97"),
      ("css-1ft68ey", 82, "input.re:98"),
      ("css-bd6qyi", 83, "input.re:99"),
      ("css-1xyl9q9", 84, "input.re:101"),
      ("css-1bpa00x", 85, "input.re:103"),
      ("css-1x4lqed", 86, "input.re:104"),
      ("css-z9qcps", 87, "input.re:105"),
      ("css-1j4e1nh", 88, "input.re:106"),
      ("css-1a64bd5", 89, "input.re:107"),
      ("css-1ndg4se", 90, "input.re:108"),
      ("css-15ntka4", 91, "input.re:109"),
      ("css-1308bd9", 92, "input.re:110"),
      ("css-8q51yg", 93, "input.re:111"),
      ("css-i3w42", 94, "input.re:112"),
      ("css-1fr4rpu", 95, "input.re:113"),
      ("css-ab3shi", 96, "input.re:114"),
      ("css-oa9j65", 97, "input.re:115"),
      ("css-b469lg", 98, "input.re:116"),
      ("css-150n2t", 99, "input.re:117"),
      ("css-1f1onvp", 100, "input.re:118"),
      ("css-a5ow9x", 101, "input.re:120"),
      ("css-gotsiy", 102, "input.re:123"),
      ("css-1iiphui", 103, "input.re:126"),
      ("css-x0n1no", 104, "input.re:128"),
      ("css-1oe21ls", 105, "input.re:129"),
      ("css-i0wr9y", 106, "input.re:130"),
      ("css-i0fp48", 107, "input.re:131"),
      ("css-1qheo6s", 108, "input.re:132"),
      ("css-127a3cx", 109, "input.re:133"),
      ("css-1kel8x4", 110, "input.re:134"),
      ("css-1ydcyn7", 111, "input.re:135"),
      ("css-1qrkkso", 112, "input.re:136"),
      ("css-172cvlx", 113, "input.re:137"),
      ("css-1fmwqcu", 114, "input.re:138"),
      ("css-jkwqoo", 115, "input.re:140"),
      ("css-1kris9b", 116, "input.re:141"),
      ("css-1g8k91w", 117, "input.re:142"),
      ("css-erafj8", 118, "input.re:143"),
    ]
  ];
  
  let fonts: array(CSS.Types.FontFamilyName.t) = [|
    `quoted("Inter"),
    `quoted("Sans"),
  |];
  let fontStack: array(CSS.Types.FontFamilyName.t) = [|`quoted("Inter")|];
  let font: CSS.Types.FontFamily.t = `quoted("Inter");
  
  CSS.make("css-oh7i91", []);
  CSS.make(
    "css-rnilhq",
    [("--584ycs", CSS.Types.FontFamilies.toString(fonts))],
  );
  CSS.make("css-1b3u7tj", []);
  CSS.make(
    "css-tyiljo",
    [("--48vae6", CSS.Types.FontFamilies.toString(fontStack))],
  );
  CSS.make("css-8dae1r", []);
  CSS.make(
    "css-1ovsc3z",
    [("--1o35tex", CSS.Types.FontFamily.toString(font))],
  );
  CSS.make("css-1lmo0lz", []);
  
  CSS.make("css-1l916l3", []);
  CSS.make("css-10609m6", []);
  CSS.make("css-1e7a27f", []);
  CSS.make("css-1lt7dq3", []);
  CSS.make("css-6ie3rx", []);
  CSS.make("css-1ucmt6r", []);
  CSS.make("css-csbvj9", []);
  CSS.make("css-1f94bj8", []);
  CSS.make("css-ceaykw", []);
  CSS.make("css-oiodk8", []);
  CSS.make("css-uhnqka", []);
  CSS.make("css-jfdr6v", []);
  CSS.make("css-kd1dky", []);
  CSS.make("css-ukptwm", []);
  CSS.make("css-r7f7wb", []);
  CSS.make("css-w8l4m8", []);
  CSS.make("css-nq87or", []);
  CSS.make("css-g3n7n5", []);
  CSS.make("css-1w82qi8", []);
  CSS.make("css-1lf4zhd", []);
  CSS.make("css-9wkllz", []);
  CSS.make("css-1p8pftp", []);
  CSS.make("css-5q41zz", []);
  CSS.make("css-136qo0e", []);
  CSS.make("css-zy3rdz", []);
  CSS.make("css-fp4tdr", []);
  CSS.make("css-8kqpbi", []);
  CSS.make("css-17p3xy3", []);
  CSS.make("css-1j9w87", []);
  CSS.make("css-1f6eo4u", []);
  CSS.make("css-18gqzup", []);
  CSS.make("css-1va45ak", []);
  CSS.make("css-1iqv85m", []);
  CSS.make("css-1fkveo4", []);
  CSS.make("css-11w19nm", []);
  CSS.make("css-1o6gaui", []);
  CSS.make("css-1whm9u0", []);
  CSS.make("css-1rqj4xe", []);
  CSS.make("css-1fgc2vw", []);
  CSS.make("css-7g41nu", []);
  CSS.make("css-1m9863i", []);
  CSS.make("css-phknfb", []);
  
  CSS.make("css-1b65wjg", []);
  CSS.make("css-19gv1hh", []);
  CSS.make("css-j4w9uk", []);
  CSS.make("css-123wbh4", []);
  CSS.make("css-1vs7gtb", []);
  CSS.make("css-zehvi9", []);
  CSS.make("css-1pyyzq7", []);
  CSS.make("css-vzk38y", []);
  CSS.make("css-9uqxp7", []);
  CSS.make("css-75zn96", []);
  CSS.make("css-17dplcy", []);
  CSS.make("css-sxryde", []);
  CSS.make("css-1hrt30e", []);
  CSS.make("css-9herw6", []);
  CSS.make("css-gczuj8", []);
  CSS.make("css-5jihx2", []);
  CSS.make("css-1wwyio5", []);
  CSS.make("css-14a666y", []);
  CSS.make("css-j1c0gs", []);
  CSS.make("css-nnin11", []);
  CSS.make("css-hlko1m", []);
  CSS.make("css-13wsa78", []);
  CSS.make("css-17tyudn", []);
  CSS.make("css-8ah3oo", []);
  CSS.make("css-1dqp0az", []);
  CSS.make("css-194k9cc", []);
  CSS.make("css-9jejn5", []);
  CSS.make("css-1fk6pbs", []);
  CSS.make("css-67curd", []);
  CSS.make("css-1n9m639", []);
  CSS.make("css-1ft68ey", []);
  CSS.make("css-bd6qyi", []);
  CSS.make("css-1xyl9q9", []);
  CSS.make("css-1bpa00x", []);
  CSS.make("css-1x4lqed", []);
  CSS.make("css-z9qcps", []);
  CSS.make("css-1j4e1nh", []);
  CSS.make("css-1a64bd5", []);
  CSS.make("css-1ndg4se", []);
  CSS.make("css-15ntka4", []);
  CSS.make("css-1308bd9", []);
  CSS.make("css-8q51yg", []);
  CSS.make("css-i3w42", []);
  CSS.make("css-1fr4rpu", []);
  CSS.make("css-ab3shi", []);
  CSS.make("css-oa9j65", []);
  CSS.make("css-b469lg", []);
  CSS.make("css-150n2t", []);
  CSS.make("css-1f1onvp", []);
  CSS.make("css-a5ow9x", []);
  CSS.make("css-gotsiy", []);
  CSS.make("css-1iiphui", []);
  CSS.make("css-x0n1no", []);
  CSS.make("css-1oe21ls", []);
  CSS.make("css-i0wr9y", []);
  CSS.make("css-i0fp48", []);
  CSS.make("css-1qheo6s", []);
  CSS.make("css-127a3cx", []);
  CSS.make("css-1kel8x4", []);
  CSS.make("css-1ydcyn7", []);
  CSS.make("css-1qrkkso", []);
  CSS.make("css-172cvlx", []);
  CSS.make("css-1fmwqcu", []);
  CSS.make("css-5q41zz", []);
  CSS.make("css-jkwqoo", []);
  CSS.make("css-1kris9b", []);
  CSS.make("css-1g8k91w", []);
  CSS.make("css-erafj8", []);

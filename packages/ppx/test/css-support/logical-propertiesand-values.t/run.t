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
  [@css ".css-c11jbf{caption-side:inline-start;}"];
  [@css ".css-goqjm6{caption-side:inline-end;}"];
  [@css ".css-1vc3qef{float:inline-start;}"];
  [@css ".css-1ifzl{float:inline-end;}"];
  [@css ".css-yudx2c{clear:inline-start;}"];
  [@css ".css-qd59o8{clear:inline-end;}"];
  [@css ".css-1bfk1ah{resize:block;}"];
  [@css ".css-u64xfx{resize:inline;}"];
  [@css ".css-4fxs1a{block-size:100px;}"];
  [@css ".css-3s61jk{inline-size:100px;}"];
  [@css ".css-zyg2w4{min-block-size:100px;}"];
  [@css ".css-13ywzh9{min-inline-size:100px;}"];
  [@css ".css-kv2mi{max-block-size:100px;}"];
  [@css ".css-6s118m{max-inline-size:100px;}"];
  [@css ".css-1odrj44{margin-block:10px;}"];
  [@css ".css-1kfzdxe{margin-block:10px 10px;}"];
  [@css ".css-1yv8h1k{margin-block-start:10px;}"];
  [@css ".css-bzzh52{margin-block-end:10px;}"];
  [@css ".css-1416vv8{margin-inline:10px;}"];
  [@css ".css-yahpdy{margin-inline:10px 10px;}"];
  [@css
    ".css-qpeltf{-webkit-margin-inline-start:10px;margin-inline-start:10px;}"
  ];
  [@css ".css-1t80nw7{-webkit-margin-inline-end:10px;margin-inline-end:10px;}"];
  [@css ".css-iltoff{inset:10px;}"];
  [@css ".css-n9bjv{inset:10px 10px;}"];
  [@css ".css-l6dvz{inset:10px 10px 10px;}"];
  [@css ".css-6gt0ni{inset:10px 10px 10px 10px;}"];
  [@css ".css-1isj6pm{inset-block:10px;}"];
  [@css ".css-19txu6j{inset-block:10px 10px;}"];
  [@css ".css-17qkbu2{inset-block-start:10px;}"];
  [@css ".css-8my5ou{inset-block-end:10px;}"];
  [@css ".css-xtxfhn{inset-inline:10px;}"];
  [@css ".css-oaadwa{inset-inline:10px 10px;}"];
  [@css ".css-zcw1co{inset-inline-start:10px;}"];
  [@css ".css-6da4wz{inset-inline-end:10px;}"];
  [@css ".css-1t7jd4y{padding-block:10px;}"];
  [@css ".css-yf6yfk{padding-block:10px 10px;}"];
  [@css ".css-yw1nnf{padding-block-start:10px;}"];
  [@css ".css-12kn12x{padding-block-end:10px;}"];
  [@css ".css-1lxidgp{padding-inline:10px;}"];
  [@css ".css-m3e0qz{padding-inline:10px 10px;}"];
  [@css
    ".css-g1lpd3{-webkit-padding-inline-start:10px;padding-inline-start:10px;}"
  ];
  [@css ".css-9uba1h{-webkit-padding-inline-end:10px;padding-inline-end:10px;}"];
  [@css ".css-52ytgx{border-block:1px;}"];
  [@css ".css-129tssj{border-block:2px dotted;}"];
  [@css ".css-1jpy27{border-block:medium dashed green;}"];
  [@css ".css-183uora{border-block-start:1px;}"];
  [@css ".css-1ut99cl{border-block-start:2px dotted;}"];
  [@css ".css-ymdhjt{border-block-start:medium dashed green;}"];
  [@css ".css-16wro6p{border-block-start-width:thin;}"];
  [@css ".css-xpz2bh{border-block-start-style:dotted;}"];
  [@css ".css-19r8nbq{border-block-start-color:navy;}"];
  [@css ".css-1r40nwn{border-block-end:1px;}"];
  [@css ".css-11637ud{border-block-end:2px dotted;}"];
  [@css ".css-gmbtwk{border-block-end:medium dashed green;}"];
  [@css ".css-2dyrwa{border-block-end-width:thin;}"];
  [@css ".css-1a52fp4{border-block-end-style:dotted;}"];
  [@css ".css-1jlwwv1{border-block-end-color:navy;}"];
  [@css ".css-1f8ufx0{border-block-color:navy blue;}"];
  [@css ".css-4xo3l1{border-inline:1px;}"];
  [@css ".css-19m6jlz{border-inline:2px dotted;}"];
  [@css ".css-15qn4v2{border-inline:medium dashed green;}"];
  [@css ".css-c1xqjd{border-inline-start:1px;}"];
  [@css ".css-1pdh3z0{border-inline-start:2px dotted;}"];
  [@css ".css-1m9qxts{border-inline-start:medium dashed green;}"];
  [@css ".css-1bhz2og{border-inline-start-width:thin;}"];
  [@css ".css-j50ch0{border-inline-start-style:dotted;}"];
  [@css ".css-h1hyfx{border-inline-start-color:navy;}"];
  [@css ".css-1sxryuj{border-inline-end:1px;}"];
  [@css ".css-1ehstxo{border-inline-end:2px dotted;}"];
  [@css ".css-11s2llu{border-inline-end:medium dashed green;}"];
  [@css ".css-1rjlv7b{border-inline-end-width:thin;}"];
  [@css ".css-s5p2i{border-inline-end-style:dotted;}"];
  [@css ".css-1ritusv{border-inline-end-color:navy;}"];
  [@css ".css-16h18yc{border-inline-color:navy blue;}"];
  [@css ".css-1vj9khq{border-start-start-radius:0;}"];
  [@css ".css-1dy1vtr{border-start-start-radius:50%;}"];
  [@css ".css-zsnhl2{border-start-start-radius:250px 100px;}"];
  [@css ".css-fargu4{border-start-end-radius:0;}"];
  [@css ".css-3fhq9k{border-start-end-radius:50%;}"];
  [@css ".css-1g5fqta{border-start-end-radius:250px 100px;}"];
  [@css ".css-m2z6q8{border-end-start-radius:0;}"];
  [@css ".css-7jct0{border-end-start-radius:50%;}"];
  [@css ".css-xkhr3h{border-end-start-radius:250px 100px;}"];
  [@css ".css-1mpj6rs{border-end-end-radius:0;}"];
  [@css ".css-1c4juy4{border-end-end-radius:50%;}"];
  [@css ".css-y2q0g1{border-end-end-radius:250px 100px;}"];
  [@css.classes
    [
      ("css-c11jbf", 0, "input.re:2"),
      ("css-goqjm6", 1, "input.re:3"),
      ("css-1vc3qef", 2, "input.re:4"),
      ("css-1ifzl", 3, "input.re:5"),
      ("css-yudx2c", 4, "input.re:6"),
      ("css-qd59o8", 5, "input.re:7"),
      ("css-1bfk1ah", 6, "input.re:8"),
      ("css-u64xfx", 7, "input.re:9"),
      ("css-4fxs1a", 8, "input.re:10"),
      ("css-3s61jk", 9, "input.re:11"),
      ("css-zyg2w4", 10, "input.re:12"),
      ("css-13ywzh9", 11, "input.re:13"),
      ("css-kv2mi", 12, "input.re:14"),
      ("css-6s118m", 13, "input.re:15"),
      ("css-1odrj44", 14, "input.re:16"),
      ("css-1kfzdxe", 15, "input.re:17"),
      ("css-1yv8h1k", 16, "input.re:18"),
      ("css-bzzh52", 17, "input.re:19"),
      ("css-1416vv8", 18, "input.re:20"),
      ("css-yahpdy", 19, "input.re:21"),
      ("css-qpeltf", 20, "input.re:22"),
      ("css-1t80nw7", 21, "input.re:23"),
      ("css-iltoff", 22, "input.re:24"),
      ("css-n9bjv", 23, "input.re:25"),
      ("css-l6dvz", 24, "input.re:26"),
      ("css-6gt0ni", 25, "input.re:27"),
      ("css-1isj6pm", 26, "input.re:28"),
      ("css-19txu6j", 27, "input.re:29"),
      ("css-17qkbu2", 28, "input.re:30"),
      ("css-8my5ou", 29, "input.re:31"),
      ("css-xtxfhn", 30, "input.re:32"),
      ("css-oaadwa", 31, "input.re:33"),
      ("css-zcw1co", 32, "input.re:34"),
      ("css-6da4wz", 33, "input.re:35"),
      ("css-1t7jd4y", 34, "input.re:36"),
      ("css-yf6yfk", 35, "input.re:37"),
      ("css-yw1nnf", 36, "input.re:38"),
      ("css-12kn12x", 37, "input.re:39"),
      ("css-1lxidgp", 38, "input.re:40"),
      ("css-m3e0qz", 39, "input.re:41"),
      ("css-g1lpd3", 40, "input.re:42"),
      ("css-9uba1h", 41, "input.re:43"),
      ("css-52ytgx", 42, "input.re:44"),
      ("css-129tssj", 43, "input.re:45"),
      ("css-1jpy27", 44, "input.re:46"),
      ("css-183uora", 45, "input.re:47"),
      ("css-1ut99cl", 46, "input.re:48"),
      ("css-ymdhjt", 47, "input.re:49"),
      ("css-16wro6p", 48, "input.re:50"),
      ("css-xpz2bh", 49, "input.re:51"),
      ("css-19r8nbq", 50, "input.re:52"),
      ("css-1r40nwn", 51, "input.re:53"),
      ("css-11637ud", 52, "input.re:54"),
      ("css-gmbtwk", 53, "input.re:55"),
      ("css-2dyrwa", 54, "input.re:56"),
      ("css-1a52fp4", 55, "input.re:57"),
      ("css-1jlwwv1", 56, "input.re:58"),
      ("css-1f8ufx0", 57, "input.re:61"),
      ("css-4xo3l1", 58, "input.re:62"),
      ("css-19m6jlz", 59, "input.re:63"),
      ("css-15qn4v2", 60, "input.re:64"),
      ("css-c1xqjd", 61, "input.re:65"),
      ("css-1pdh3z0", 62, "input.re:66"),
      ("css-1m9qxts", 63, "input.re:67"),
      ("css-1bhz2og", 64, "input.re:68"),
      ("css-j50ch0", 65, "input.re:69"),
      ("css-h1hyfx", 66, "input.re:70"),
      ("css-1sxryuj", 67, "input.re:71"),
      ("css-1ehstxo", 68, "input.re:72"),
      ("css-11s2llu", 69, "input.re:73"),
      ("css-1rjlv7b", 70, "input.re:74"),
      ("css-s5p2i", 71, "input.re:75"),
      ("css-1ritusv", 72, "input.re:76"),
      ("css-16h18yc", 73, "input.re:79"),
      ("css-1vj9khq", 74, "input.re:80"),
      ("css-1dy1vtr", 75, "input.re:81"),
      ("css-zsnhl2", 76, "input.re:82"),
      ("css-fargu4", 77, "input.re:83"),
      ("css-3fhq9k", 78, "input.re:84"),
      ("css-1g5fqta", 79, "input.re:85"),
      ("css-m2z6q8", 80, "input.re:86"),
      ("css-7jct0", 81, "input.re:87"),
      ("css-xkhr3h", 82, "input.re:88"),
      ("css-1mpj6rs", 83, "input.re:89"),
      ("css-1c4juy4", 84, "input.re:90"),
      ("css-y2q0g1", 85, "input.re:91"),
    ]
  ];
  
  CSS.make("css-c11jbf", []);
  CSS.make("css-goqjm6", []);
  CSS.make("css-1vc3qef", []);
  CSS.make("css-1ifzl", []);
  CSS.make("css-yudx2c", []);
  CSS.make("css-qd59o8", []);
  CSS.make("css-1bfk1ah", []);
  CSS.make("css-u64xfx", []);
  CSS.make("css-4fxs1a", []);
  CSS.make("css-3s61jk", []);
  CSS.make("css-zyg2w4", []);
  CSS.make("css-13ywzh9", []);
  CSS.make("css-kv2mi", []);
  CSS.make("css-6s118m", []);
  CSS.make("css-1odrj44", []);
  CSS.make("css-1kfzdxe", []);
  CSS.make("css-1yv8h1k", []);
  CSS.make("css-bzzh52", []);
  CSS.make("css-1416vv8", []);
  CSS.make("css-yahpdy", []);
  CSS.make("css-qpeltf", []);
  CSS.make("css-1t80nw7", []);
  CSS.make("css-iltoff", []);
  CSS.make("css-n9bjv", []);
  CSS.make("css-l6dvz", []);
  CSS.make("css-6gt0ni", []);
  CSS.make("css-1isj6pm", []);
  CSS.make("css-19txu6j", []);
  CSS.make("css-17qkbu2", []);
  CSS.make("css-8my5ou", []);
  CSS.make("css-xtxfhn", []);
  CSS.make("css-oaadwa", []);
  CSS.make("css-zcw1co", []);
  CSS.make("css-6da4wz", []);
  CSS.make("css-1t7jd4y", []);
  CSS.make("css-yf6yfk", []);
  CSS.make("css-yw1nnf", []);
  CSS.make("css-12kn12x", []);
  CSS.make("css-1lxidgp", []);
  CSS.make("css-m3e0qz", []);
  CSS.make("css-g1lpd3", []);
  CSS.make("css-9uba1h", []);
  CSS.make("css-52ytgx", []);
  CSS.make("css-129tssj", []);
  CSS.make("css-1jpy27", []);
  CSS.make("css-183uora", []);
  CSS.make("css-1ut99cl", []);
  CSS.make("css-ymdhjt", []);
  CSS.make("css-16wro6p", []);
  CSS.make("css-xpz2bh", []);
  CSS.make("css-19r8nbq", []);
  CSS.make("css-1r40nwn", []);
  CSS.make("css-11637ud", []);
  CSS.make("css-gmbtwk", []);
  CSS.make("css-2dyrwa", []);
  CSS.make("css-1a52fp4", []);
  CSS.make("css-1jlwwv1", []);
  
  CSS.make("css-1f8ufx0", []);
  CSS.make("css-4xo3l1", []);
  CSS.make("css-19m6jlz", []);
  CSS.make("css-15qn4v2", []);
  CSS.make("css-c1xqjd", []);
  CSS.make("css-1pdh3z0", []);
  CSS.make("css-1m9qxts", []);
  CSS.make("css-1bhz2og", []);
  CSS.make("css-j50ch0", []);
  CSS.make("css-h1hyfx", []);
  CSS.make("css-1sxryuj", []);
  CSS.make("css-1ehstxo", []);
  CSS.make("css-11s2llu", []);
  CSS.make("css-1rjlv7b", []);
  CSS.make("css-s5p2i", []);
  CSS.make("css-1ritusv", []);
  
  CSS.make("css-16h18yc", []);
  CSS.make("css-1vj9khq", []);
  CSS.make("css-1dy1vtr", []);
  CSS.make("css-zsnhl2", []);
  CSS.make("css-fargu4", []);
  CSS.make("css-3fhq9k", []);
  CSS.make("css-1g5fqta", []);
  CSS.make("css-m2z6q8", []);
  CSS.make("css-7jct0", []);
  CSS.make("css-xkhr3h", []);
  CSS.make("css-1mpj6rs", []);
  CSS.make("css-1c4juy4", []);
  CSS.make("css-y2q0g1", []);

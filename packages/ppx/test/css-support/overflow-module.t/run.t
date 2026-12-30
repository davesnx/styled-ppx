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
  [@css ".css-xxkbkm{line-clamp:none;}"];
  [@css ".css-1s8gpd5{line-clamp:1;}"];
  [@css ".css-qlqiw3{max-lines:none;}"];
  [@css ".css-12sb7pi{max-lines:1;}"];
  [@css ".css-12s9wgk{overflow-x:visible;}"];
  [@css ".css-1gpnijm{overflow-x:hidden;}"];
  [@css ".css-iyxt9v{overflow-x:clip;}"];
  [@css ".css-svw9xm{overflow-x:scroll;}"];
  [@css ".css-1nidd80{overflow-x:auto;}"];
  [@css ".css-6juar9{overflow-y:visible;}"];
  [@css ".css-hg1vwe{overflow-y:hidden;}"];
  [@css ".css-1083zno{overflow-y:clip;}"];
  [@css ".css-z86k0t{overflow-y:scroll;}"];
  [@css ".css-10liv8l{overflow-y:auto;}"];
  [@css ".css-5tnjss{overflow-inline:visible;}"];
  [@css ".css-6aaimk{overflow-inline:hidden;}"];
  [@css ".css-1k7h584{overflow-inline:clip;}"];
  [@css ".css-kjyonv{overflow-inline:scroll;}"];
  [@css ".css-1gbzg9i{overflow-inline:auto;}"];
  [@css ".css-13jczuq{overflow-block:visible;}"];
  [@css ".css-7skajs{overflow-block:hidden;}"];
  [@css ".css-1nmikjt{overflow-block:clip;}"];
  [@css ".css-14ljl8p{overflow-block:scroll;}"];
  [@css ".css-aljoay{overflow-block:auto;}"];
  [@css ".css-10psa20{scrollbar-gutter:auto;}"];
  [@css ".css-1gfvx60{scrollbar-gutter:stable;}"];
  [@css ".css-jhcj21{scrollbar-gutter:both-edges stable;}"];
  [@css ".css-yzwi1c{scrollbar-gutter:stable both-edges;}"];
  [@css ".css-1he8iy1{overflow-clip-margin:content-box;}"];
  [@css ".css-1f5xwd3{overflow-clip-margin:padding-box;}"];
  [@css ".css-1v1gtqf{overflow-clip-margin:border-box;}"];
  [@css ".css-19k2du2{overflow-clip-margin:20px;}"];
  [@css ".css-7f3u8{overflow-clip-margin:1em;}"];
  [@css ".css-11cmt14{overflow-clip-margin:content-box 5px;}"];
  [@css ".css-145zj54{overflow-clip-margin:5px content-box;}"];
  [@css.classes
    [
      ("css-xxkbkm", 0, "input.re:2"),
      ("css-1s8gpd5", 1, "input.re:3"),
      ("css-qlqiw3", 2, "input.re:6"),
      ("css-12sb7pi", 3, "input.re:7"),
      ("css-12s9wgk", 4, "input.re:8"),
      ("css-1gpnijm", 5, "input.re:9"),
      ("css-iyxt9v", 6, "input.re:10"),
      ("css-svw9xm", 7, "input.re:11"),
      ("css-1nidd80", 8, "input.re:12"),
      ("css-6juar9", 9, "input.re:13"),
      ("css-hg1vwe", 10, "input.re:14"),
      ("css-1083zno", 11, "input.re:15"),
      ("css-z86k0t", 12, "input.re:16"),
      ("css-10liv8l", 13, "input.re:17"),
      ("css-5tnjss", 14, "input.re:18"),
      ("css-6aaimk", 15, "input.re:19"),
      ("css-1k7h584", 16, "input.re:20"),
      ("css-kjyonv", 17, "input.re:21"),
      ("css-1gbzg9i", 18, "input.re:22"),
      ("css-13jczuq", 19, "input.re:23"),
      ("css-7skajs", 20, "input.re:24"),
      ("css-1nmikjt", 21, "input.re:25"),
      ("css-14ljl8p", 22, "input.re:26"),
      ("css-aljoay", 23, "input.re:27"),
      ("css-10psa20", 24, "input.re:28"),
      ("css-1gfvx60", 25, "input.re:29"),
      ("css-jhcj21", 26, "input.re:30"),
      ("css-yzwi1c", 27, "input.re:31"),
      ("css-1he8iy1", 28, "input.re:32"),
      ("css-1f5xwd3", 29, "input.re:33"),
      ("css-1v1gtqf", 30, "input.re:34"),
      ("css-19k2du2", 31, "input.re:35"),
      ("css-7f3u8", 32, "input.re:36"),
      ("css-11cmt14", 33, "input.re:37"),
      ("css-145zj54", 34, "input.re:38"),
    ]
  ];
  
  CSS.make("css-xxkbkm", []);
  CSS.make("css-1s8gpd5", []);
  
  CSS.make("css-qlqiw3", []);
  CSS.make("css-12sb7pi", []);
  CSS.make("css-12s9wgk", []);
  CSS.make("css-1gpnijm", []);
  CSS.make("css-iyxt9v", []);
  CSS.make("css-svw9xm", []);
  CSS.make("css-1nidd80", []);
  CSS.make("css-6juar9", []);
  CSS.make("css-hg1vwe", []);
  CSS.make("css-1083zno", []);
  CSS.make("css-z86k0t", []);
  CSS.make("css-10liv8l", []);
  CSS.make("css-5tnjss", []);
  CSS.make("css-6aaimk", []);
  CSS.make("css-1k7h584", []);
  CSS.make("css-kjyonv", []);
  CSS.make("css-1gbzg9i", []);
  CSS.make("css-13jczuq", []);
  CSS.make("css-7skajs", []);
  CSS.make("css-1nmikjt", []);
  CSS.make("css-14ljl8p", []);
  CSS.make("css-aljoay", []);
  CSS.make("css-10psa20", []);
  CSS.make("css-1gfvx60", []);
  CSS.make("css-jhcj21", []);
  CSS.make("css-yzwi1c", []);
  CSS.make("css-1he8iy1", []);
  CSS.make("css-1f5xwd3", []);
  CSS.make("css-1v1gtqf", []);
  CSS.make("css-19k2du2", []);
  CSS.make("css-7f3u8", []);
  CSS.make("css-11cmt14", []);
  CSS.make("css-145zj54", []);

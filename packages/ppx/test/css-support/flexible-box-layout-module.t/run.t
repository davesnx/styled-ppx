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
  [@css "@property --1vshjkf{syntax:\"*\";inherits:false;}"];
  [@css "@property --ik6xn5{syntax:\"*\";inherits:false;}"];
  [@css "@property --1dkyzl4{syntax:\"*\";inherits:false;}"];
  [@css "@property --9xpvdg{syntax:\"*\";inherits:false;}"];
  [@css "@property --4an53o{syntax:\"*\";inherits:false;}"];
  [@css "@property --jxyf7m{syntax:\"*\";inherits:false;}"];
  [@css "@property --c9ri5q_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --ne4096_2{syntax:\"*\";inherits:false;}"];
  [@css ".css-s5qic5{align-content:flex-start;}"];
  [@css ".css-x9m2pf{align-content:flex-end;}"];
  [@css ".css-3xkgeb{align-content:space-between;}"];
  [@css ".css-1r5szrr{align-content:space-around;}"];
  [@css ".css-6k5ok9{align-items:flex-start;}"];
  [@css ".css-f8rhve{align-items:flex-end;}"];
  [@css ".css-yj8bsg{align-self:flex-start;}"];
  [@css ".css-12o1r1i{align-self:flex-end;}"];
  [@css ".css-1xs35i1{display:flex;}"];
  [@css ".css-qj7rr1{display:inline-flex;}"];
  [@css ".css-1v2pby2{-webkit-flex:none;-ms-flex:none;flex:none;}"];
  [@css ".css-hs98qv{-webkit-flex:5 7 10%;-ms-flex:5 7 10%;flex:5 7 10%;}"];
  [@css ".css-eq7sj8{-webkit-flex:2;-ms-flex:2;flex:2;}"];
  [@css ".css-n2soye{-webkit-flex:10em;-ms-flex:10em;flex:10em;}"];
  [@css ".css-q3n2bf{-webkit-flex:30%;-ms-flex:30%;flex:30%;}"];
  [@css
    ".css-14e8qvt{-webkit-flex:min-content;-ms-flex:min-content;flex:min-content;}"
  ];
  [@css ".css-1xcy5bx{-webkit-flex:1 30px;-ms-flex:1 30px;flex:1 30px;}"];
  [@css ".css-7tbvwi{-webkit-flex:2 2;-ms-flex:2 2;flex:2 2;}"];
  [@css ".css-ap39u0{-webkit-flex:2 2 10%;-ms-flex:2 2 10%;flex:2 2 10%;}"];
  [@css
    ".css-1vi381o{-webkit-flex:var(--1vshjkf);-ms-flex:var(--1vshjkf);flex:var(--1vshjkf);}"
  ];
  [@css
    ".css-9a4anc{-webkit-flex:var(--ik6xn5) var(--1dkyzl4);-ms-flex:var(--ik6xn5) var(--1dkyzl4);flex:var(--ik6xn5) var(--1dkyzl4);}"
  ];
  [@css
    ".css-17zyzpf{-webkit-flex:var(--9xpvdg) var(--4an53o) var(--jxyf7m);-ms-flex:var(--9xpvdg) var(--4an53o) var(--jxyf7m);flex:var(--9xpvdg) var(--4an53o) var(--jxyf7m);}"
  ];
  [@css
    ".css-kw9c6w{-webkit-flex:var(--c9ri5q_1) var(--ne4096_2);-ms-flex:var(--c9ri5q_1) var(--ne4096_2);flex:var(--c9ri5q_1) var(--ne4096_2);}"
  ];
  [@css ".css-16nik1e{flex-basis:auto;}"];
  [@css ".css-1cerxcg{flex-basis:content;}"];
  [@css ".css-1tmlat3{flex-basis:1px;}"];
  [@css
    ".css-bm1iky{-webkit-flex-direction:row;-ms-flex-direction:row;flex-direction:row;}"
  ];
  [@css
    ".css-2ymb8d{-webkit-flex-direction:row-reverse;-ms-flex-direction:row-reverse;flex-direction:row-reverse;}"
  ];
  [@css
    ".css-suhdtl{-webkit-flex-direction:column;-ms-flex-direction:column;flex-direction:column;}"
  ];
  [@css
    ".css-11b47a8{-webkit-flex-direction:column-reverse;-ms-flex-direction:column-reverse;flex-direction:column-reverse;}"
  ];
  [@css ".css-1guk2gx{flex-flow:row;}"];
  [@css ".css-z5ii77{flex-flow:row-reverse;}"];
  [@css ".css-rsmluh{flex-flow:column;}"];
  [@css ".css-x2da1b{flex-flow:column-reverse;}"];
  [@css ".css-1pee0n1{flex-flow:wrap;}"];
  [@css ".css-c97pqh{flex-flow:wrap-reverse;}"];
  [@css ".css-mzw3a1{flex-flow:row wrap;}"];
  [@css ".css-1s04vck{flex-flow:row-reverse nowrap;}"];
  [@css ".css-rbo6mf{flex-flow:column wrap;}"];
  [@css ".css-1xpnpkl{flex-flow:column-reverse wrap-reverse;}"];
  [@css ".css-1b6dy5h{flex-grow:0;}"];
  [@css ".css-ryvx67{flex-grow:5;}"];
  [@css ".css-1ajnd6m{flex-shrink:1;}"];
  [@css ".css-jvh0n7{flex-shrink:10;}"];
  [@css ".css-15kn5e1{flex-wrap:nowrap;}"];
  [@css ".css-cy0nsi{flex-wrap:wrap;}"];
  [@css ".css-1myjg62{flex-wrap:wrap-reverse;}"];
  [@css ".css-123r1wm{justify-content:flex-start;}"];
  [@css ".css-1h8opfj{justify-content:flex-end;}"];
  [@css ".css-1w60foy{justify-content:space-between;}"];
  [@css ".css-q66z57{justify-content:space-around;}"];
  [@css ".css-jgm3nz{min-height:auto;}"];
  [@css ".css-a4uiqs{min-width:auto;}"];
  [@css ".css-9tr57r{order:0;}"];
  [@css ".css-1qla7dd{order:1;}"];
  [@css.classes
    [
      ("css-s5qic5", 8, "input.re:9"),
      ("css-x9m2pf", 9, "input.re:10"),
      ("css-3xkgeb", 10, "input.re:11"),
      ("css-1r5szrr", 11, "input.re:12"),
      ("css-6k5ok9", 12, "input.re:13"),
      ("css-f8rhve", 13, "input.re:14"),
      ("css-yj8bsg", 14, "input.re:15"),
      ("css-12o1r1i", 15, "input.re:16"),
      ("css-1xs35i1", 16, "input.re:17"),
      ("css-qj7rr1", 17, "input.re:18"),
      ("css-1v2pby2", 18, "input.re:19"),
      ("css-hs98qv", 19, "input.re:20"),
      ("css-eq7sj8", 20, "input.re:21"),
      ("css-n2soye", 21, "input.re:22"),
      ("css-q3n2bf", 22, "input.re:23"),
      ("css-14e8qvt", 23, "input.re:24"),
      ("css-1xcy5bx", 24, "input.re:25"),
      ("css-7tbvwi", 25, "input.re:26"),
      ("css-ap39u0", 26, "input.re:27"),
      ("css-1vi381o", 27, "input.re:28"),
      ("css-9a4anc", 28, "input.re:29"),
      ("css-17zyzpf", 29, "input.re:30"),
      ("css-kw9c6w", 30, "input.re:31"),
      ("css-16nik1e", 31, "input.re:32"),
      ("css-1cerxcg", 32, "input.re:33"),
      ("css-1tmlat3", 33, "input.re:34"),
      ("css-bm1iky", 34, "input.re:35"),
      ("css-2ymb8d", 35, "input.re:36"),
      ("css-suhdtl", 36, "input.re:37"),
      ("css-11b47a8", 37, "input.re:38"),
      ("css-1guk2gx", 38, "input.re:39"),
      ("css-z5ii77", 39, "input.re:40"),
      ("css-rsmluh", 40, "input.re:41"),
      ("css-x2da1b", 41, "input.re:42"),
      ("css-1pee0n1", 42, "input.re:43"),
      ("css-c97pqh", 43, "input.re:44"),
      ("css-mzw3a1", 44, "input.re:45"),
      ("css-1s04vck", 45, "input.re:46"),
      ("css-rbo6mf", 46, "input.re:47"),
      ("css-1xpnpkl", 47, "input.re:48"),
      ("css-1b6dy5h", 48, "input.re:49"),
      ("css-ryvx67", 49, "input.re:50"),
      ("css-1ajnd6m", 50, "input.re:51"),
      ("css-jvh0n7", 51, "input.re:52"),
      ("css-15kn5e1", 52, "input.re:53"),
      ("css-cy0nsi", 53, "input.re:54"),
      ("css-1myjg62", 54, "input.re:55"),
      ("css-123r1wm", 55, "input.re:56"),
      ("css-1h8opfj", 56, "input.re:57"),
      ("css-1w60foy", 57, "input.re:58"),
      ("css-q66z57", 58, "input.re:59"),
      ("css-jgm3nz", 59, "input.re:60"),
      ("css-a4uiqs", 60, "input.re:61"),
      ("css-9tr57r", 61, "input.re:62"),
      ("css-1qla7dd", 62, "input.re:63"),
    ]
  ];
  module X = {
    let value = `num(1.);
    let value2 = `num(1.);
    let flex1 = `num(1.);
    let min = `px(500);
  };
  
  CSS.make("css-s5qic5", []);
  CSS.make("css-x9m2pf", []);
  CSS.make("css-3xkgeb", []);
  CSS.make("css-1r5szrr", []);
  CSS.make("css-6k5ok9", []);
  CSS.make("css-f8rhve", []);
  CSS.make("css-yj8bsg", []);
  CSS.make("css-12o1r1i", []);
  CSS.make("css-1xs35i1", []);
  CSS.make("css-qj7rr1", []);
  CSS.make("css-1v2pby2", []);
  CSS.make("css-hs98qv", []);
  CSS.make("css-eq7sj8", []);
  CSS.make("css-n2soye", []);
  CSS.make("css-q3n2bf", []);
  CSS.make("css-14e8qvt", []);
  CSS.make("css-1xcy5bx", []);
  CSS.make("css-7tbvwi", []);
  CSS.make("css-ap39u0", []);
  CSS.make("css-1vi381o", [("--1vshjkf", CSS.Types.Flex.toString(X.flex1))]);
  CSS.make(
    "css-9a4anc",
    [
      ("--ik6xn5", CSS.Types.FlexGrow.toString(X.value)),
      ("--1dkyzl4", CSS.Types.FlexShrink.toString(X.value2)),
    ],
  );
  CSS.make(
    "css-17zyzpf",
    [
      ("--9xpvdg", CSS.Types.FlexGrow.toString(X.value)),
      ("--4an53o", CSS.Types.FlexShrink.toString(X.value2)),
      ("--jxyf7m", CSS.Types.FlexBasis.toString(X.min)),
    ],
  );
  CSS.make(
    "css-kw9c6w",
    [
      ("--c9ri5q_1", CSS.Types.FlexGrow.toString(X.value)),
      ("--ne4096_2", CSS.Types.FlexShrink.toString(X.value)),
    ],
  );
  CSS.make("css-16nik1e", []);
  CSS.make("css-1cerxcg", []);
  CSS.make("css-1tmlat3", []);
  CSS.make("css-bm1iky", []);
  CSS.make("css-2ymb8d", []);
  CSS.make("css-suhdtl", []);
  CSS.make("css-11b47a8", []);
  CSS.make("css-1guk2gx", []);
  CSS.make("css-z5ii77", []);
  CSS.make("css-rsmluh", []);
  CSS.make("css-x2da1b", []);
  CSS.make("css-1pee0n1", []);
  CSS.make("css-c97pqh", []);
  CSS.make("css-mzw3a1", []);
  CSS.make("css-1s04vck", []);
  CSS.make("css-rbo6mf", []);
  CSS.make("css-1xpnpkl", []);
  CSS.make("css-1b6dy5h", []);
  CSS.make("css-ryvx67", []);
  CSS.make("css-1ajnd6m", []);
  CSS.make("css-jvh0n7", []);
  CSS.make("css-15kn5e1", []);
  CSS.make("css-cy0nsi", []);
  CSS.make("css-1myjg62", []);
  CSS.make("css-123r1wm", []);
  CSS.make("css-1h8opfj", []);
  CSS.make("css-1w60foy", []);
  CSS.make("css-q66z57", []);
  CSS.make("css-jgm3nz", []);
  CSS.make("css-a4uiqs", []);
  CSS.make("css-9tr57r", []);
  CSS.make("css-1qla7dd", []);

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
  [@css ".css-83tl7c{overscroll-behavior:contain;}"];
  [@css ".css-786ugq{overscroll-behavior:none;}"];
  [@css ".css-y74u6t{overscroll-behavior:auto;}"];
  [@css ".css-iuqtva{overscroll-behavior:contain contain;}"];
  [@css ".css-vn42y1{overscroll-behavior:none contain;}"];
  [@css ".css-1kop5b2{overscroll-behavior:auto contain;}"];
  [@css ".css-1hvwhpy{overscroll-behavior:contain none;}"];
  [@css ".css-1to6xof{overscroll-behavior:none none;}"];
  [@css ".css-b7aryl{overscroll-behavior:auto none;}"];
  [@css ".css-thgxkb{overscroll-behavior:contain auto;}"];
  [@css ".css-1c844kf{overscroll-behavior:none auto;}"];
  [@css ".css-1wrp10s{overscroll-behavior:auto auto;}"];
  [@css ".css-3sfm8f{overscroll-behavior-x:contain;}"];
  [@css ".css-1wk21pq{overscroll-behavior-x:none;}"];
  [@css ".css-1an2ngb{overscroll-behavior-x:auto;}"];
  [@css ".css-1wtece9{overscroll-behavior-y:contain;}"];
  [@css ".css-7k0thl{overscroll-behavior-y:none;}"];
  [@css ".css-1f0tqw1{overscroll-behavior-y:auto;}"];
  [@css ".css-10z6m3s{overscroll-behavior-inline:contain;}"];
  [@css ".css-1jcqqs{overscroll-behavior-inline:none;}"];
  [@css ".css-yxj5wn{overscroll-behavior-inline:auto;}"];
  [@css ".css-1876ldm{overscroll-behavior-block:contain;}"];
  [@css ".css-e7tdmy{overscroll-behavior-block:none;}"];
  [@css ".css-8dx435{overscroll-behavior-block:auto;}"];
  [@css.classes
    [
      ("css-83tl7c", 0, "input.re:2"),
      ("css-786ugq", 1, "input.re:3"),
      ("css-y74u6t", 2, "input.re:4"),
      ("css-iuqtva", 3, "input.re:5"),
      ("css-vn42y1", 4, "input.re:6"),
      ("css-1kop5b2", 5, "input.re:7"),
      ("css-1hvwhpy", 6, "input.re:8"),
      ("css-1to6xof", 7, "input.re:9"),
      ("css-b7aryl", 8, "input.re:10"),
      ("css-thgxkb", 9, "input.re:11"),
      ("css-1c844kf", 10, "input.re:12"),
      ("css-1wrp10s", 11, "input.re:13"),
      ("css-3sfm8f", 12, "input.re:14"),
      ("css-1wk21pq", 13, "input.re:15"),
      ("css-1an2ngb", 14, "input.re:16"),
      ("css-1wtece9", 15, "input.re:17"),
      ("css-7k0thl", 16, "input.re:18"),
      ("css-1f0tqw1", 17, "input.re:19"),
      ("css-10z6m3s", 18, "input.re:20"),
      ("css-1jcqqs", 19, "input.re:21"),
      ("css-yxj5wn", 20, "input.re:22"),
      ("css-1876ldm", 21, "input.re:23"),
      ("css-e7tdmy", 22, "input.re:24"),
      ("css-8dx435", 23, "input.re:25"),
    ]
  ];
  
  CSS.make("css-83tl7c", []);
  CSS.make("css-786ugq", []);
  CSS.make("css-y74u6t", []);
  CSS.make("css-iuqtva", []);
  CSS.make("css-vn42y1", []);
  CSS.make("css-1kop5b2", []);
  CSS.make("css-1hvwhpy", []);
  CSS.make("css-1to6xof", []);
  CSS.make("css-b7aryl", []);
  CSS.make("css-thgxkb", []);
  CSS.make("css-1c844kf", []);
  CSS.make("css-1wrp10s", []);
  CSS.make("css-3sfm8f", []);
  CSS.make("css-1wk21pq", []);
  CSS.make("css-1an2ngb", []);
  CSS.make("css-1wtece9", []);
  CSS.make("css-7k0thl", []);
  CSS.make("css-1f0tqw1", []);
  CSS.make("css-10z6m3s", []);
  CSS.make("css-1jcqqs", []);
  CSS.make("css-yxj5wn", []);
  CSS.make("css-1876ldm", []);
  CSS.make("css-e7tdmy", []);
  CSS.make("css-8dx435", []);

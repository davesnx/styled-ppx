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
  [@css ".css-16ww638{contain:none;}"];
  [@css ".css-14vb8l7{contain:strict;}"];
  [@css ".css-7zx1s5{contain:content;}"];
  [@css ".css-10oi0kg{contain:size;}"];
  [@css ".css-1bdrmmw{contain:layout;}"];
  [@css ".css-12lahr4{contain:paint;}"];
  [@css ".css-bsc0tu{contain:size layout;}"];
  [@css ".css-15jylpc{contain:size paint;}"];
  [@css ".css-10o1v5l{contain:size layout paint;}"];
  [@css ".css-12uio07{width:5cqw;}"];
  [@css ".css-18ak6fi{width:5cqh;}"];
  [@css ".css-pghzvh{width:5cqi;}"];
  [@css ".css-sil01q{width:5cqb;}"];
  [@css ".css-1qu2bx6{width:5cqmin;}"];
  [@css ".css-18chu45{width:5cqmax;}"];
  [@css ".css-1mx86ka{container-type:normal;}"];
  [@css ".css-1g9esw6{container-type:size;}"];
  [@css ".css-1qri8vz{container-type:inline-size;}"];
  [@css ".css-1jwad9w{container-name:none;}"];
  [@css ".css-i67939{container-name:x;}"];
  [@css ".css-12kaist{container-name:x y;}"];
  [@css ".css-bvs48s{container:none;}"];
  [@css ".css-1dch9ed{container:x / normal;}"];
  [@css ".css-1yxduul{container:x / size;}"];
  [@css ".css-i1f4vq{container:x / inline-size;}"];
  [@css ".css-o98cc4{container:x y / size;}"];
  [@css.classes
    [
      ("css-16ww638", 0, "input.re:2"),
      ("css-14vb8l7", 1, "input.re:3"),
      ("css-7zx1s5", 2, "input.re:4"),
      ("css-10oi0kg", 3, "input.re:5"),
      ("css-1bdrmmw", 4, "input.re:6"),
      ("css-12lahr4", 5, "input.re:7"),
      ("css-bsc0tu", 6, "input.re:8"),
      ("css-15jylpc", 7, "input.re:9"),
      ("css-10o1v5l", 8, "input.re:10"),
      ("css-12uio07", 9, "input.re:22"),
      ("css-18ak6fi", 10, "input.re:23"),
      ("css-pghzvh", 11, "input.re:24"),
      ("css-sil01q", 12, "input.re:25"),
      ("css-1qu2bx6", 13, "input.re:26"),
      ("css-18chu45", 14, "input.re:27"),
      ("css-1mx86ka", 15, "input.re:28"),
      ("css-1g9esw6", 16, "input.re:29"),
      ("css-1qri8vz", 17, "input.re:30"),
      ("css-1jwad9w", 18, "input.re:31"),
      ("css-i67939", 19, "input.re:32"),
      ("css-12kaist", 20, "input.re:33"),
      ("css-bvs48s", 21, "input.re:34"),
      ("css-1dch9ed", 22, "input.re:35"),
      ("css-1yxduul", 23, "input.re:36"),
      ("css-i1f4vq", 24, "input.re:37"),
      ("css-o98cc4", 25, "input.re:38"),
    ]
  ];
  
  CSS.make("css-16ww638", []);
  CSS.make("css-14vb8l7", []);
  CSS.make("css-7zx1s5", []);
  CSS.make("css-10oi0kg", []);
  CSS.make("css-1bdrmmw", []);
  CSS.make("css-12lahr4", []);
  CSS.make("css-bsc0tu", []);
  CSS.make("css-15jylpc", []);
  CSS.make("css-10o1v5l", []);
  
  CSS.make("css-12uio07", []);
  CSS.make("css-18ak6fi", []);
  CSS.make("css-pghzvh", []);
  CSS.make("css-sil01q", []);
  CSS.make("css-1qu2bx6", []);
  CSS.make("css-18chu45", []);
  CSS.make("css-1mx86ka", []);
  CSS.make("css-1g9esw6", []);
  CSS.make("css-1qri8vz", []);
  CSS.make("css-1jwad9w", []);
  CSS.make("css-i67939", []);
  CSS.make("css-12kaist", []);
  CSS.make("css-bvs48s", []);
  CSS.make("css-1dch9ed", []);
  CSS.make("css-1yxduul", []);
  CSS.make("css-i1f4vq", []);
  CSS.make("css-o98cc4", []);

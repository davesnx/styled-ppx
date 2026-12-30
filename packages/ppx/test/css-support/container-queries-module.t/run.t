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
  [@css ".css-1mx86ka{container-type:normal;}"];
  [@css ".css-1g9esw6{container-type:size;}"];
  [@css ".css-1qri8vz{container-type:inline-size;}"];
  [@css ".css-1jwad9w{container-name:none;}"];
  [@css ".css-1fom5l5{container-name:sidebar;}"];
  [@css ".css-103s1px{container-name:sidebar main;}"];
  [@css ".css-tih2gt{container:sidebar / inline-size;}"];
  [@css ".css-115cd6a{container:sidebar / size;}"];
  [@css ".css-bvs48s{container:none;}"];
  [@css.classes
    [
      ("css-1mx86ka", 0, "input.re:2"),
      ("css-1g9esw6", 1, "input.re:3"),
      ("css-1qri8vz", 2, "input.re:4"),
      ("css-1jwad9w", 3, "input.re:5"),
      ("css-1fom5l5", 4, "input.re:6"),
      ("css-103s1px", 5, "input.re:7"),
      ("css-tih2gt", 6, "input.re:8"),
      ("css-115cd6a", 7, "input.re:9"),
      ("css-bvs48s", 8, "input.re:10"),
    ]
  ];
  
  CSS.make("css-1mx86ka", []);
  CSS.make("css-1g9esw6", []);
  CSS.make("css-1qri8vz", []);
  CSS.make("css-1jwad9w", []);
  CSS.make("css-1fom5l5", []);
  CSS.make("css-103s1px", []);
  CSS.make("css-tih2gt", []);
  CSS.make("css-115cd6a", []);
  CSS.make("css-bvs48s", []);

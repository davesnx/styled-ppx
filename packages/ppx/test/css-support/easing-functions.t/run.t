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
  [@css ".css-fdvj80{transition-timing-function:steps(2, jump-start);}"];
  [@css ".css-1vg5xph{transition-timing-function:steps(2, jump-end);}"];
  [@css ".css-1c75wp9{transition-timing-function:steps(1, jump-both);}"];
  [@css ".css-62a0va{transition-timing-function:steps(2, jump-none);}"];
  [@css.classes
    [
      ("css-fdvj80", 0, "input.re:2"),
      ("css-1vg5xph", 1, "input.re:3"),
      ("css-1c75wp9", 2, "input.re:4"),
      ("css-62a0va", 3, "input.re:5"),
    ]
  ];
  
  CSS.make("css-fdvj80", []);
  CSS.make("css-1vg5xph", []);
  CSS.make("css-1c75wp9", []);
  CSS.make("css-62a0va", []);

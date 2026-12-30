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
  [@css
    ".css-14ilw7v{-webkit-user-select:none;-moz-user-select:none;-ms-user-select:none;user-select:none;}.css-14ilw7v .recharts-cartesian-grid-horizontal line:nth-last-child(1){stroke-opacity:0;}.css-14ilw7v .recharts-cartesian-grid-horizontal line:nth-last-child(2){stroke-opacity:0;}.css-14ilw7v .recharts-scatter .recharts-scatter-symbol .recharts-symbols{opacity:0.8;}.css-14ilw7v .recharts-scatter .recharts-scatter-symbol .recharts-symbols:hover{opacity:1;}"
  ];
  [@css.classes [("css-14ilw7v", 0, "input.re:9")]];
  [@css.bindings [("Input._chart", "css-14ilw7v")]];
  
  let _chart = CSS.make("css-14ilw7v", []);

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
  [@css ".css-1aukvq3{fill-rule:nonzero;}"];
  [@css ".css-1ce5qk6{fill-rule:evenodd;}"];
  [@css ".css-14pqn4t{fill-opacity:0.5;}"];
  [@css ".css-1nnuda6{fill-opacity:45%;}"];
  [@css ".css-w3j8mx{stroke-width:0;}"];
  [@css ".css-1aose8w{stroke-width:1px;}"];
  [@css ".css-mjg0ab{stroke-width:25%;}"];
  [@css ".css-1oe3c{stroke-linecap:butt;}"];
  [@css ".css-2o9vcl{stroke-linecap:round;}"];
  [@css ".css-1y54xd2{stroke-linecap:square;}"];
  [@css ".css-1uj0hkh{stroke-linejoin:miter;}"];
  [@css ".css-wjddl6{stroke-linejoin:bevel;}"];
  [@css ".css-1eyhgxh{stroke-linejoin:round;}"];
  [@css ".css-1hvuvg6{stroke-miterlimit:4;}"];
  [@css.classes
    [
      ("css-1aukvq3", 0, "input.re:7"),
      ("css-1ce5qk6", 1, "input.re:8"),
      ("css-14pqn4t", 2, "input.re:62"),
      ("css-1nnuda6", 3, "input.re:63"),
      ("css-w3j8mx", 4, "input.re:69"),
      ("css-1aose8w", 5, "input.re:70"),
      ("css-mjg0ab", 6, "input.re:71"),
      ("css-1oe3c", 7, "input.re:75"),
      ("css-2o9vcl", 8, "input.re:76"),
      ("css-1y54xd2", 9, "input.re:77"),
      ("css-1uj0hkh", 10, "input.re:80"),
      ("css-wjddl6", 11, "input.re:81"),
      ("css-1eyhgxh", 12, "input.re:82"),
      ("css-1hvuvg6", 13, "input.re:87"),
    ]
  ];
  
  CSS.make("css-1aukvq3", []);
  CSS.make("css-1ce5qk6", []);
  
  CSS.make("css-14pqn4t", []);
  CSS.make("css-1nnuda6", []);
  
  CSS.make("css-w3j8mx", []);
  CSS.make("css-1aose8w", []);
  CSS.make("css-mjg0ab", []);
  
  CSS.make("css-1oe3c", []);
  CSS.make("css-2o9vcl", []);
  CSS.make("css-1y54xd2", []);
  
  CSS.make("css-1uj0hkh", []);
  CSS.make("css-wjddl6", []);
  CSS.make("css-1eyhgxh", []);
  
  CSS.make("css-1hvuvg6", []);

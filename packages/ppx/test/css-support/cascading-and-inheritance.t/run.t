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
  [@css ".css-12a9eut{color:unset;}"];
  [@css ".css-1msc8eh{font-weight:unset;}"];
  [@css ".css-1s3prti{background-image:unset;}"];
  [@css ".css-1m633yf{width:unset;}"];
  [@css.classes
    [
      ("css-12a9eut", 0, "input.re:2"),
      ("css-1msc8eh", 1, "input.re:3"),
      ("css-1s3prti", 2, "input.re:4"),
      ("css-1m633yf", 3, "input.re:5"),
    ]
  ];
  
  CSS.make("css-12a9eut", []);
  CSS.make("css-1msc8eh", []);
  CSS.make("css-1s3prti", []);
  CSS.make("css-1m633yf", []);

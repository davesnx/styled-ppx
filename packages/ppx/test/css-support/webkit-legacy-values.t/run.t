This test ensures the ppx generates the correct output against styled-ppx.native
If this test fail means that the module is not in sync with the ppx

Regression test for dash-prefixed webkit registry keys: <-webkit-gradient-type>
and <-webkit-mask-box-repeat> used to be referenced without the leading dash,
crashing the compiler with "Rule not found in registry: webkit-gradient-type"
and "Rule not found in registry: webkit-mask-box-repeat".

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
    ".css-1sq82i6{background:-webkit-gradient(linear, left top, left bottom, from(red), to(blue));}"
  ];
  [@css
    ".css-1xnrixy{background:-webkit-gradient(radial, center center, 0px, center center, 100px, from(blue), to(red));}"
  ];
  [@css
    ".css-1oyqg56{-webkit-mask-box-image:url(\"mask.png\") 10px 10px 10px 10px stretch stretch;}"
  ];
  [@css
    ".css-1mzem8w{-webkit-mask-box-image:url(\"mask.png\") 5% 5% 5% 5% round repeat;}"
  ];
  [@css.classes
    [
      ("css-1sq82i6", 0, "input.re:5"),
      ("css-1xnrixy", 1, "input.re:8"),
      ("css-1oyqg56", 2, "input.re:12"),
      ("css-1mzem8w", 3, "input.re:13"),
    ]
  ];
  
  CSS.make("css-1sq82i6", []);
  CSS.make("css-1xnrixy", []);
  
  CSS.make("css-1oyqg56", []);
  CSS.make("css-1mzem8w", []);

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
  [@css ".css-nlce11{image-rendering:auto;}"];
  [@css ".css-1y2aple{image-rendering:crisp-edges;}"];
  [@css ".css-1mqdn7{image-rendering:pixelated;}"];
  [@css
    ".css-qzl2v{background-image:image-set(\"cat.png\" 1x, \"cat-2x.png\" 2x);}"
  ];
  [@css
    ".css-1v0z4v6{background-image:image-set(\"cat.png\" 1dppx, \"cat-2x.png\" 2dppx);}"
  ];
  [@css
    ".css-1x117oe{background-image:image-set(\"cat.png\" 96dpi, \"cat-2x.png\" 192dpi);}"
  ];
  [@css ".css-1jjf7zk{background-image:image-set(\"cat.png\" 37dpcm);}"];
  [@css.classes
    [
      ("css-nlce11", 0, "input.re:5"),
      ("css-1y2aple", 1, "input.re:6"),
      ("css-1mqdn7", 2, "input.re:7"),
      ("css-qzl2v", 3, "input.re:10"),
      ("css-1v0z4v6", 4, "input.re:11"),
      ("css-1x117oe", 5, "input.re:12"),
      ("css-1jjf7zk", 6, "input.re:13"),
    ]
  ];
  
  CSS.make("css-nlce11", []);
  CSS.make("css-1y2aple", []);
  CSS.make("css-1mqdn7", []);
  
  CSS.make("css-qzl2v", []);
  CSS.make("css-1v0z4v6", []);
  CSS.make("css-1x117oe", []);
  CSS.make("css-1jjf7zk", []);

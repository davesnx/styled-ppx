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
  [@css ".css-8dt21u{display:ruby;}"];
  [@css ".css-amad1q{display:ruby-base;}"];
  [@css ".css-1htvtjc{display:ruby-text;}"];
  [@css ".css-ustl2t{display:ruby-base-container;}"];
  [@css ".css-iwla8k{display:ruby-text-container;}"];
  [@css.classes
    [
      ("css-8dt21u", 0, "input.re:2"),
      ("css-amad1q", 1, "input.re:3"),
      ("css-1htvtjc", 2, "input.re:4"),
      ("css-ustl2t", 3, "input.re:5"),
      ("css-iwla8k", 4, "input.re:6"),
    ]
  ];
  
  CSS.make("css-8dt21u", []);
  CSS.make("css-amad1q", []);
  CSS.make("css-1htvtjc", []);
  CSS.make("css-ustl2t", []);
  CSS.make("css-iwla8k", []);

This test ensures autoprefixing happens in the PPX extraction path.

  $ cat > dune-project << EOF
  > (lang dune 3.10)
  > EOF

  $ cat > dune << EOF
  > (executable
  >  (name input)
  >  (libraries styled-ppx.native)
  >  (preprocess (pps styled-ppx)))
  > EOF

  $ cat > input.re << EOF
  > [%css {|text-size-adjust: none;|}];
  > [%css {|text-decoration: line-through;|}];
  > [%css {|display: grid;|}];
  > [%css {|animation-iteration-count: infinite;|}];
  > [%css {|backdrop-filter: blur(30px);|}];
  > EOF

  $ dune build

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css
    ".css-1krod0s{-webkit-text-size-adjust:none;-moz-text-size-adjust:none;-ms-text-size-adjust:none;text-size-adjust:none;}"
  ];
  [@css
    ".css-zun5x8{-webkit-text-decoration:line-through;text-decoration:line-through;}"
  ];
  [@css ".css-8xmkv6{display:grid;}"];
  [@css
    ".css-h1tdvu{-webkit-animation-iteration-count:infinite;animation-iteration-count:infinite;}"
  ];
  [@css
    ".css-1sgllfd{-webkit-backdrop-filter:blur(30px);backdrop-filter:blur(30px);}"
  ];
  [@css.classes
    [
      ("css-1krod0s", 0, "input.re:1"),
      ("css-zun5x8", 1, "input.re:2"),
      ("css-8xmkv6", 2, "input.re:3"),
      ("css-h1tdvu", 3, "input.re:4"),
      ("css-1sgllfd", 4, "input.re:5"),
    ]
  ];
  CSS.make("css-1krod0s", []);
  CSS.make("css-zun5x8", []);
  CSS.make("css-8xmkv6", []);
  CSS.make("css-h1tdvu", []);
  CSS.make("css-1sgllfd", []);

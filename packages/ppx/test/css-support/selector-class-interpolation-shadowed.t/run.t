Shadowing follows OCaml semantics: `&.$(foo)` resolves to the second
`let foo` binding (the one visible at the reference site).

  $ cat > dune-project << EOF
  > (lang dune 3.10)
  > EOF

  $ cat > dune << EOF
  > (executable
  >  (name input)
  >  (libraries styled-ppx.native)
  >  (preprocess (pps styled-ppx)))
  > EOF

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css ".css-14bkack{color:red;}"];
  [@css ".css-17cpyfb{color:blue;}"];
  [@css ".css-7jtvnx.css-17cpyfb{font-weight:bold;}"];
  [@css.classes
    [
      ("css-14bkack", 0, "input.re:5"),
      ("css-17cpyfb", 1, "input.re:8"),
      ("css-7jtvnx", 2, "input.re:10"),
    ]
  ];
  [@css.bindings [("Input.foo", "css-17cpyfb"), ("Input.bar", "css-7jtvnx")]];
  
  let foo = CSS.make("css-14bkack", []);
  let _ = foo;
  
  let foo = CSS.make("css-17cpyfb", []);
  
  let bar = CSS.make("css-7jtvnx", []);
  
  let _ = (foo, bar);

  $ dune build

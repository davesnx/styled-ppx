The marker has zero effect on selector interpolation. Atom hashes,
extracted CSS, and resolved selectors are byte-identical between
--dev and no-flag runs. Only the first argument to CSS.make differs.

  $ cat > dune-project << EOF
  > (lang dune 3.10)
  > EOF

  $ cat > dune << EOF
  > (executable
  >  (name input)
  >  (libraries styled-ppx.native)
  >  (preprocess (pps styled-ppx -- --dev)))
  > EOF

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css ".css-14bkack{color:red;}"];
  [@css ".css-ksc9gf.css-14bkack{color:blue;}"];
  [@css.classes
    [("css-14bkack", 0, "input.re:8"), ("css-ksc9gf", 1, "input.re:10")]
  ];
  [@css.bindings [("Input.foo", "css-14bkack"), ("Input.bar", "css-ksc9gf")]];
  
  let foo = CSS.make("cx-foo css-14bkack", []);
  
  let bar = CSS.make("cx-bar css-ksc9gf", []);
  
  let _ = (foo, bar);

  $ dune build

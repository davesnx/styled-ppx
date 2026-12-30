A multi-declaration source binding fans out into a compound chain
(`&.cssA.cssB`) when referenced by another [%css]'s selector.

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
  [@css ".css-1gqictc{display:flex;gap:1rem;}"];
  [@css ".css-1yqkso1.css-1gqictc{color:red;}"];
  [@css.classes
    [("css-1gqictc", 0, "input.re:8"), ("css-1yqkso1", 1, "input.re:13")]
  ];
  [@css.bindings
    [("Input.composed", "css-1gqictc"), ("Input.user", "css-1yqkso1")]
  ];
  
  let composed = CSS.make("css-1gqictc", []);
  
  let user = CSS.make("css-1yqkso1", []);
  
  let _ = (composed, user);

  $ dune build

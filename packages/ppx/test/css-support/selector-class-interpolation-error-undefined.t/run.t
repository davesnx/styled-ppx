A selector ref can resolve to an earlier string literal binding.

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
  [@css ".css-1nrlyj1.css-foo{color:red;}"];
  [@css.classes [("css-1nrlyj1", 0, "input.re:5")]];
  [@css.bindings [("Input.bad", "css-1nrlyj1")]];
  
  let undefined = "css-foo";
  
  let bad = CSS.make("css-1nrlyj1", []);
  
  let _ = (undefined, bad);

  $ dune build

Anonymous bindings (`let _ = ...`) and statement-position [%css] (no
enclosing let) get no marker even with --dev. The `_` filter inside
`Dev_mode.marker` matches `Local_selector_environment.register`'s anonymous-binding
behavior; this keeps the two debug affordances symmetric.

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
  [@css ".css-1rlhc49{color:red;}"];
  [@css ".css-10dcfy7{color:blue;}"];
  [@css ".css-wzcrfv{color:green;}"];
  [@css.classes
    [
      ("css-1rlhc49", 0, "input.re:9"),
      ("css-10dcfy7", 1, "input.re:11"),
      ("css-wzcrfv", 2, "input.re:14"),
    ]
  ];
  [@css.bindings [("Input.named", "css-wzcrfv")]];
  
  let _ = CSS.make("css-1rlhc49", []);
  
  CSS.make("css-10dcfy7", []);
  
  let named = CSS.make("cx-named css-wzcrfv", []);
  
  let _ = named;

  $ dune build

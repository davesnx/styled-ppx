Regression test: a runtime interpolation `$(x)` used inside a nested
pseudo-element selector (`&::placeholder`) must still emit the inline
`--var-...` definition (the 2nd argument of `CSS.make`), exactly like a
top-level interpolation does. If the inline list is empty `[]` for the
`::placeholder` case while the extracted `[@css ...]` payload references
`var(--var-...)`, the variable is undefined at runtime and the value falls back.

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
  [@css "@property --1cn1ot8{syntax:\"*\";inherits:false;}"];
  [@css "@property --uvte7l{syntax:\"*\";inherits:false;}"];
  [@css ".css-1hgcdvc{color:var(--1cn1ot8);}"];
  [@css ".css-yuk4cz:hover{color:var(--uvte7l);}"];
  [@css ".css-1of8wdu::placeholder{color:var(--1qomr2z);}"];
  [@css.classes
    [
      ("css-1hgcdvc", 2, "input.re:14"),
      ("css-yuk4cz", 3, "input.re:17"),
      ("css-1of8wdu", 4, "input.re:20"),
    ]
  ];
  [@css.bindings
    [
      ("Input.topLevel", "css-1hgcdvc"),
      ("Input.hover", "css-yuk4cz"),
      ("Input.placeholder", "css-1of8wdu"),
    ]
  ];
  
  let c = CSS.hex("ff0000");
  
  let topLevel =
    CSS.make("css-1hgcdvc", [("--1cn1ot8", CSS.Types.Color.toString(c))]);
  
  let hover =
    CSS.make("css-yuk4cz", [("--uvte7l", CSS.Types.Color.toString(c))]);
  
  let placeholder =
    CSS.make("css-1of8wdu", [("--1qomr2z", CSS.Types.Color.toString(c))]);
  
  let _ = (topLevel, hover, placeholder);

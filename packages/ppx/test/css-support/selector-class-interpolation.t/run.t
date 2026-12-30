Same-module class-name interpolation in [%css] selectors must resolve at
extraction time. No literal `$(name)` should appear in the extracted CSS,
and the runtime `CSS.make` call must carry an empty list (no phantom
`--var-XXX` entries for selector references).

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
  [@css ".css-ksc9gf.css-14bkack{color:blue;}"];
  [@css
    ".css-ud8x78{background-size:1rem 1rem;-webkit-animation-duration:1000ms;animation-duration:1000ms;}"
  ];
  [@css
    ".css-v82mn1{background-color:blue;}.css-v82mn1:disabled:not(.css-v82mn1.css-ud8x78){background-color:gray;}"
  ];
  [@css.classes
    [
      ("css-14bkack", 0, "input.re:7"),
      ("css-ksc9gf", 1, "input.re:9"),
      ("css-ud8x78", 2, "input.re:15"),
      ("css-v82mn1", 3, "input.re:22"),
    ]
  ];
  [@css.bindings
    [
      ("Input.foo", "css-14bkack"),
      ("Input.bar", "css-ksc9gf"),
      ("Input.buttonLoadingAnimation", "css-ud8x78"),
      ("Input.colorAccent", "css-v82mn1"),
    ]
  ];
  
  let foo = CSS.make("css-14bkack", []);
  
  let bar = CSS.make("css-ksc9gf", []);
  
  let buttonLoadingAnimation = CSS.make("css-ud8x78", []);
  
  let colorAccent = CSS.make("css-v82mn1", []);
  
  let _ = (foo, bar, buttonLoadingAnimation, colorAccent);

  $ dune build

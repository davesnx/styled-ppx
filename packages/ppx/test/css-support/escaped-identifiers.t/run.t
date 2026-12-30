The lexer decoded a CSS escape while reading an identifier and kept no
record that one was there, so the decoded text reached the output
unescaped. Before this fix, `.\31 a { color: red; }` (class "1a")
compiled with no error to the invalid `.1a{...}`, and `.a\.b { color: red; }`
(one class literally named "a.b") compiled to `.a.b{...}` — two classes,
silently changing what the selector matches. `consume_identifier`
(`Lexer.re`) now re-serializes the decoded name per CSSOM, so every
identifier token, including the property name in `--custom\ prop`, already
carries valid CSS. A non-ASCII identifier such as "héllo" is left untouched.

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
  [@css
    ".css-k1qop .\\31 a{color:red;}.css-k1qop .-\\31 a{color:red;}.css-k1qop #\\31 a{color:red;}.css-k1qop .a\\.b{color:red;}.css-k1qop .foo\\:bar{color:red;}.css-k1qop .a\\/b{color:red;}.css-k1qop .foo\\ bar{color:red;}.css-k1qop .héllo{color:red;}.css-k1qop .foo:not(.a\\.b){color:red;}"
  ];
  [@css ".css-1hhq13k{--custom\\ prop:red;}"];
  [@css.classes
    [("css-k1qop", 0, "input.re:2"), ("css-1hhq13k", 1, "input.re:15")]
  ];
  [@css.bindings [("Input._test", "css-k1qop")]];
  let _test = CSS.make("css-k1qop", []);
  
  CSS.make("css-1hhq13k", []);

  $ dune build

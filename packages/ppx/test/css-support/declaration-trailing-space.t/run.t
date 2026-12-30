This test ensures a declaration renders identically regardless of what
terminates it in source: an explicit `;`, the end of a block (`}`), or the
end of input. The parser drops leading and trailing whitespace from the
value, so the renderer, the autoprefixer and the validator all see the same
value: a declaration followed by a source-level space before its terminator
hashes to the same atom, with the same body, as the equivalent declaration
with no trailing space.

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
  [@css ".css-1xs35i1{display:flex;}"];
  [@css ".css-1rphjg5 > *{min-height:0;}"];
  [@css "@media (min-width: 100px) {.css-6r3lss{display:flex;}}"];
  [@css ".css-1u1ksmx{cursor:-webkit-grab;cursor:grab;}"];
  [@css.classes
    [
      ("css-1xs35i1", 0, "input.re:3"),
      ("css-1rphjg5", 1, "input.re:11"),
      ("css-6r3lss", 2, "input.re:15"),
      ("css-1u1ksmx", 3, "input.re:20"),
    ]
  ];
  
  CSS.make("css-1xs35i1", []);
  
  CSS.make("css-1xs35i1", []);
  
  CSS.make("css-1rphjg5", []);
  CSS.make("css-1rphjg5", []);
  
  CSS.make("css-6r3lss", []);
  CSS.make("css-6r3lss", []);
  
  CSS.make("css-1u1ksmx", []);
  CSS.make("css-1u1ksmx", []);

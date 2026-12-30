Functional pseudo-elements (`::part()`, `::slotted()`) and the Selectors
Level 4 "of S" form of `:nth-child()`/`:nth-last-child()` were both
unparseable (.workplace/docs/parser-audit-defects.md #7, #8): the lexer only
special-cases `nth-*` names for An+B payloads, so no other identifier
followed by `(` ever reached a pseudo-element parser, and `parse_nth_payload`
had no branch for the `of` keyword.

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
  [@css ".css-ni8jdi::part(foo){color:red;}"];
  [@css ".css-61ywik::slotted(.bar){color:blue;}"];
  [@css ".css-gqpf8u:nth-child(2n+1 of .x){color:green;}"];
  [@css ".css-198ru4w:nth-last-child(odd of .a,.b){color:yellow;}"];
  [@css.classes
    [
      ("css-ni8jdi", 0, "input.re:8"),
      ("css-61ywik", 1, "input.re:14"),
      ("css-gqpf8u", 2, "input.re:20"),
      ("css-198ru4w", 3, "input.re:26"),
    ]
  ];
  [@css.bindings
    [
      ("Input._part", "css-ni8jdi"),
      ("Input._slotted", "css-61ywik"),
      ("Input._nth_child_of", "css-gqpf8u"),
      ("Input._nth_last_child_of_list", "css-198ru4w"),
    ]
  ];
  
  let _part = CSS.make("css-ni8jdi", []);
  
  let _slotted = CSS.make("css-61ywik", []);
  
  let _nth_child_of = CSS.make("css-gqpf8u", []);
  
  let _nth_last_child_of_list = CSS.make("css-198ru4w", []);

  $ dune build

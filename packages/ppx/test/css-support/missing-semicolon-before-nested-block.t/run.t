This test ensures declaration lists accept nested selectors and `@media` blocks even when the preceding declaration omits its trailing semicolon.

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
  [@css "@property --18w12qt{syntax:\"*\";inherits:false;}"];
  [@css
    ".css-a41hh6{background-color:red;}.css-a41hh6:nth-child(2n){background-color:blue;}"
  ];
  [@css
    ".css-1shca5e{transition:max-height 400ms ease-in-out 0ms;}.css-1shca5e > *{opacity:0;transition-duration:400ms;}"
  ];
  [@css
    ".css-h9nq20{margin-bottom:24px;}@media (min-width: 1024px) {.css-h9nq20{width:50%;}}"
  ];
  [@css
    ".css-poq5p5{transition:transform 200ms ease-in-out 0ms;}.css-poq5p5.contentAfterOpen{-webkit-transform:translateY(16px);-moz-transform:translateY(16px);-ms-transform:translateY(16px);transform:translateY(16px);}"
  ];
  [@css
    ".css-1cw7g8k{border-bottom:1px solid black;}.css-1cw7g8k:last-child{padding-bottom:0;border-bottom-width:0;}"
  ];
  [@css
    ".css-ri584u{justify-content:space-between;}@media (min-width: 768px) {.css-ri584u{justify-content:center;}}"
  ];
  [@css
    ".css-pqg4dc{width:-webkit-min-content;width:-moz-min-content;width:min-content;}@media (min-width: 1200px) {.css-pqg4dc{padding-top:8px;}}"
  ];
  [@css ".css-drdn6e{height:100%;}.css-drdn6e h4{padding:0;}"];
  [@css
    ".css-1si5s9w{transition:all 200ms ease 0ms;}.css-1si5s9w.sidebarClosed{min-width:0;max-width:0;opacity:0;overflow:hidden;padding-left:0;padding-right:0;}"
  ];
  [@css ".css-1uooot3{color:red;}.css-1uooot3 .child{color:blue;}"];
  [@css ".css-1nsmnoj{color:red;}.css-1nsmnoj div{color:blue;}"];
  [@css ".css-1gvwoak{color:red;}.css-1gvwoak #child{color:blue;}"];
  [@css ".css-yvbq6s{color:red;}.css-yvbq6s svg path{fill:blue;}"];
  [@css
    ".css-1r6wyr{border-bottom:1px solid var(--18w12qt);}.css-1r6wyr:last-child{padding-bottom:0;border-bottom-width:0;}"
  ];
  [@css.classes
    [
      ("css-a41hh6", 1, "input.re:2"),
      ("css-1shca5e", 2, "input.re:12"),
      ("css-h9nq20", 3, "input.re:21"),
      ("css-poq5p5", 4, "input.re:29"),
      ("css-1cw7g8k", 5, "input.re:38"),
      ("css-ri584u", 6, "input.re:49"),
      ("css-pqg4dc", 7, "input.re:57"),
      ("css-drdn6e", 8, "input.re:65"),
      ("css-1si5s9w", 9, "input.re:73"),
      ("css-1uooot3", 10, "input.re:86"),
      ("css-1nsmnoj", 11, "input.re:95"),
      ("css-1gvwoak", 12, "input.re:104"),
      ("css-yvbq6s", 13, "input.re:113"),
      ("css-1r6wyr", 14, "input.re:122"),
    ]
  ];
  [@css.bindings
    [
      ("Input._case1", "css-a41hh6"),
      ("Input._case2", "css-1shca5e"),
      ("Input._case3", "css-h9nq20"),
      ("Input._case4", "css-poq5p5"),
      ("Input._case5", "css-1cw7g8k"),
      ("Input._case6", "css-ri584u"),
      ("Input._case7", "css-pqg4dc"),
      ("Input._case8", "css-drdn6e"),
      ("Input._case9", "css-1si5s9w"),
      ("Input._case10", "css-1uooot3"),
      ("Input._case11", "css-1nsmnoj"),
      ("Input._case12", "css-1gvwoak"),
      ("Input._case13", "css-yvbq6s"),
      ("Input._case14", "css-1r6wyr"),
    ]
  ];
  let _case1 = CSS.make("css-a41hh6", []);
  
  let _case2 = CSS.make("css-1shca5e", []);
  
  let _case3 = CSS.make("css-h9nq20", []);
  
  let _case4 = CSS.make("css-poq5p5", []);
  
  let _case5 = CSS.make("css-1cw7g8k", []);
  
  let _case6 = CSS.make("css-ri584u", []);
  
  let _case7 = CSS.make("css-pqg4dc", []);
  
  let _case8 = CSS.make("css-drdn6e", []);
  
  let _case9 = CSS.make("css-1si5s9w", []);
  
  let _case10 = CSS.make("css-1uooot3", []);
  
  let _case11 = CSS.make("css-1nsmnoj", []);
  
  let _case12 = CSS.make("css-1gvwoak", []);
  
  let _case13 = CSS.make("css-yvbq6s", []);
  
  let _case14 = borderColor =>
    CSS.make(
      "css-1r6wyr",
      [("--18w12qt", CSS.Types.Color.toString(borderColor))],
    );



This test ensures CSS Nesting's relative-selector shorthand (a nested rule's
prelude starting with a bare combinator, `> .child`/`+ .sib`/`~ .sib`) parses
and resolves `&` identically to writing the combinator after an explicit `&`.
Each pair below must render and hash to the same atom.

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
  [@css ".css-1r4r78p .parent > .child{color:red;}"];
  [@css ".css-1hjqilb .parent > .child{color:red;}"];
  [@css ".css-owhrd .parent + .sibling{color:red;}"];
  [@css ".css-62qmst .parent + .sibling{color:red;}"];
  [@css ".css-dv7wjg .parent ~ .sibling{color:red;}"];
  [@css ".css-1qzmr9m .parent ~ .sibling{color:red;}"];
  [@css ".css-rfc63q .parent > .a.b:hover{color:red;}"];
  [@css ".css-6d97gq .parent > .a.b:hover{color:red;}"];
  [@css
    ".css-17ibql7 .parent > .a{color:red;}.css-17ibql7 .parent + .b{color:red;}"
  ];
  [@css
    ".css-g2wpre .parent > .a{color:red;}.css-g2wpre .parent + .b{color:red;}"
  ];
  [@css "@media (min-width: 1px) {.css-8emsla .parent > .child{color:red;}}"];
  [@css "@media (min-width: 1px) {.css-dyqtzs .parent > .child{color:red;}}"];
  [@css.classes
    [
      ("css-1r4r78p", 0, "input.re:7"),
      ("css-1hjqilb", 1, "input.re:8"),
      ("css-owhrd", 2, "input.re:10"),
      ("css-62qmst", 3, "input.re:11"),
      ("css-dv7wjg", 4, "input.re:13"),
      ("css-1qzmr9m", 5, "input.re:14"),
      ("css-rfc63q", 6, "input.re:17"),
      ("css-6d97gq", 7, "input.re:18"),
      ("css-17ibql7", 8, "input.re:21"),
      ("css-g2wpre", 9, "input.re:22"),
      ("css-8emsla", 10, "input.re:25"),
      ("css-dyqtzs", 11, "input.re:26"),
    ]
  ];
  
  CSS.make("css-1r4r78p", []);
  CSS.make("css-1hjqilb", []);
  
  CSS.make("css-owhrd", []);
  CSS.make("css-62qmst", []);
  
  CSS.make("css-dv7wjg", []);
  CSS.make("css-1qzmr9m", []);
  
  CSS.make("css-rfc63q", []);
  CSS.make("css-6d97gq", []);
  
  CSS.make("css-17ibql7", []);
  CSS.make("css-g2wpre", []);
  
  CSS.make("css-8emsla", []);
  CSS.make("css-dyqtzs", []);

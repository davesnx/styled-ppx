This test ensures the ppx generates the correct output against styled-ppx.native
If this test fail means that the module is not in sync with the ppx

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
  [@css ".css-smzj17{width:5rem;}"];
  [@css ".css-h92kuc{width:5ch;}"];
  [@css ".css-1rv9aof{width:5vw;}"];
  [@css ".css-1ba44c{width:5vh;}"];
  [@css ".css-1jzr8yg{width:5vmin;}"];
  [@css ".css-mmpapf{width:5vmax;}"];
  [@css ".css-1iif53n{width:calc(1px + 2px);}"];
  [@css ".css-131ftxy{width:calc(5px * 2);}"];
  [@css ".css-cjtdep{width:calc(5px - 10px);}"];
  [@css ".css-197j5wo{width:calc(1vw - 1px);}"];
  [@css ".css-eijjax{width:100%;}"];
  [@css ".css-i1huee{padding:5rem;}"];
  [@css ".css-m061bd{padding:5ch;}"];
  [@css ".css-1h1piu5{padding:5vw;}"];
  [@css ".css-1mezgyp{padding:5vh;}"];
  [@css ".css-1a3zso9{padding:5vmin;}"];
  [@css ".css-ntlq1p{padding:5vmax;}"];
  [@css.classes
    [
      ("css-smzj17", 0, "input.re:2"),
      ("css-h92kuc", 1, "input.re:3"),
      ("css-1rv9aof", 2, "input.re:4"),
      ("css-1ba44c", 3, "input.re:5"),
      ("css-1jzr8yg", 4, "input.re:6"),
      ("css-mmpapf", 5, "input.re:7"),
      ("css-1iif53n", 6, "input.re:8"),
      ("css-131ftxy", 7, "input.re:9"),
      ("css-cjtdep", 8, "input.re:11"),
      ("css-197j5wo", 9, "input.re:12"),
      ("css-eijjax", 10, "input.re:13"),
      ("css-i1huee", 11, "input.re:14"),
      ("css-m061bd", 12, "input.re:15"),
      ("css-1h1piu5", 13, "input.re:16"),
      ("css-1mezgyp", 14, "input.re:17"),
      ("css-1a3zso9", 15, "input.re:18"),
      ("css-ntlq1p", 16, "input.re:19"),
    ]
  ];
  
  CSS.make("css-smzj17", []);
  CSS.make("css-h92kuc", []);
  CSS.make("css-1rv9aof", []);
  CSS.make("css-1ba44c", []);
  CSS.make("css-1jzr8yg", []);
  CSS.make("css-mmpapf", []);
  CSS.make("css-1iif53n", []);
  CSS.make("css-131ftxy", []);
  CSS.make("css-131ftxy", []);
  CSS.make("css-cjtdep", []);
  CSS.make("css-197j5wo", []);
  CSS.make("css-eijjax", []);
  CSS.make("css-i1huee", []);
  CSS.make("css-m061bd", []);
  CSS.make("css-1h1piu5", []);
  CSS.make("css-1mezgyp", []);
  CSS.make("css-1a3zso9", []);
  CSS.make("css-ntlq1p", []);


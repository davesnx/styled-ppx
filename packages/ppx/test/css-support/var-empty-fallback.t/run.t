This test ensures var() accepts an explicitly empty fallback (`var(--x,)`),
per css-variables-1 where the fallback is `<declaration-value>?` (may be
empty), while still accepting a non-empty multi-token fallback and still
rejecting nothing where a comma isn't present at all.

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
  [@css ".css-qj2nks{color:var(--x);}"];
  [@css ".css-izc3m3{color:var(--x,);}"];
  [@css ".css-4ou08c{color:var(--x, );}"];
  [@css ".css-wnikk5{margin:var(--m, 1px 2px);}"];
  [@css ".css-i43kz9{color:var(--x, var(--y,));}"];
  [@css.classes
    [
      ("css-qj2nks", 0, "input.re:3"),
      ("css-izc3m3", 1, "input.re:4"),
      ("css-4ou08c", 2, "input.re:5"),
      ("css-wnikk5", 3, "input.re:6"),
      ("css-i43kz9", 4, "input.re:7"),
    ]
  ];
  
  CSS.make("css-qj2nks", []);
  CSS.make("css-izc3m3", []);
  CSS.make("css-4ou08c", []);
  CSS.make("css-wnikk5", []);
  CSS.make("css-i43kz9", []);

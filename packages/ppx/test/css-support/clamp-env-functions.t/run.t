This test ensures clamp() and env() are reachable from length and percentage
properties, not just registered as standalone functions.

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
  [@css ".css-1h0a1fm{width:clamp(10px, 5vw, 100px);}"];
  [@css ".css-1kh8ji4{padding-top:env(safe-area-inset-top);}"];
  [@css ".css-11305c7{padding-top:env(safe-area-inset-top, 8px);}"];
  [@css ".css-mt9gm5{font-size:clamp(1rem, 2.5vw, 2rem);}"];
  [@css ".css-1m1utdj{max-width:clamp(20%, 50vw, 80%);}"];
  [@css ".css-i31jqa{width:calc(clamp(1px, 2vw, 3px) + 1px);}"];
  [@css.classes
    [
      ("css-1h0a1fm", 0, "input.re:1"),
      ("css-1kh8ji4", 1, "input.re:2"),
      ("css-11305c7", 2, "input.re:3"),
      ("css-mt9gm5", 3, "input.re:4"),
      ("css-1m1utdj", 4, "input.re:5"),
      ("css-i31jqa", 5, "input.re:6"),
    ]
  ];
  CSS.make("css-1h0a1fm", []);
  CSS.make("css-1kh8ji4", []);
  CSS.make("css-11305c7", []);
  CSS.make("css-mt9gm5", []);
  CSS.make("css-1m1utdj", []);
  CSS.make("css-i31jqa", []);

  $ dune build

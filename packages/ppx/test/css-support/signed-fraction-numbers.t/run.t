This test locks down signed-fraction numbers (a sign directly followed by a
decimal point, with no leading digit, e.g. `-.5px`). CSS Syntax Level 3
allows this spelling; the lexer's `consume_number` used to only match a sign
when followed immediately by a digit, so it consumed nothing for `-.5`, left
an empty number representation, and crashed the whole PPX with
`Failure("float_of_string")` instead of producing a located error or a
token.

The renderer always normalizes the numeric spelling it emits. `-.5px`
renders as `-0.5px`: a leading zero is added, the same as the existing
`.5px` -> `0.5px` normalization. `+.5px` renders as `0.5px`: the leading
zero is added and the redundant "+" is dropped. `-.5e1px` renders as its
evaluated form, `-5px`. This normalization is pre-existing renderer
behavior. This fix only lets the lexer reach the renderer without crashing;
it does not change how numbers render.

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
  [@css ".css-xdo6p0{margin:-0.5px;}"];
  [@css ".css-u7o1zf{margin:0.5px;}"];
  [@css ".css-8c29a7{transition:opacity 0.3s ease -0.1s;}"];
  [@css ".css-r649nl{top:-5px;}"];
  [@css.classes
    [
      ("css-xdo6p0", 0, "input.re:1"),
      ("css-u7o1zf", 1, "input.re:2"),
      ("css-8c29a7", 2, "input.re:3"),
      ("css-r649nl", 3, "input.re:4"),
    ]
  ];
  CSS.make("css-xdo6p0", []);
  CSS.make("css-u7o1zf", []);
  CSS.make("css-8c29a7", []);
  CSS.make("css-r649nl", []);

  $ dune build

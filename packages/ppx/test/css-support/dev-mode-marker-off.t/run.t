Without --dev, [%css] output is identical to before: no marker class
prepended to the className. Same input as dev-mode-marker.t but with
the flag omitted, locking in that the marker is purely opt-in.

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
  [@css ".css-13p9j4n{display:flex;padding:12px;}"];
  [@css ".css-lxnd5r{color:red;}"];
  [@css.classes
    [("css-13p9j4n", 0, "input.re:6"), ("css-lxnd5r", 1, "input.re:8")]
  ];
  [@css.bindings
    [("Input.layout", "css-13p9j4n"), ("Input.button", "css-lxnd5r")]
  ];
  
  let layout = CSS.make("css-13p9j4n", []);
  
  let button = CSS.make("css-lxnd5r", []);
  
  let _ = (layout, button);

  $ dune build

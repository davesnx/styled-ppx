When the PPX is invoked with --dev, every named [%css] binding gets a
leading `cx-<name>` marker class. The marker is a plain string token
prepended to the className list inside CSS.make; it is not emitted as
a CSS rule.

  $ cat > dune-project << EOF
  > (lang dune 3.10)
  > EOF

  $ cat > dune << EOF
  > (executable
  >  (name input)
  >  (libraries styled-ppx.native)
  >  (preprocess (pps styled-ppx -- --dev)))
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
  
  let layout = CSS.make("cx-layout css-13p9j4n", []);
  
  let button = CSS.make("cx-button css-lxnd5r", []);
  
  let _ = (layout, button);

  $ dune build

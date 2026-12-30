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
  File "input.re", line 11, characters 23-28:
  11 |     text-decoration: $(cosas);
                              ^^^^^
  Error: The value cosas has type [> `bold ]
         but an expression was expected of type
           [< `inherit_
            | `initial
            | `none
            | `revert
            | `revertLayer
            | `unset
            | `value of Css_types.TextDecoration.value
            | `var of string
            | `varDefault of string * string ]
         The second variant type does not allow tag(s) `bold
  [1]

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css "@property --18e26iu{syntax:\"*\";inherits:false;}"];
  [@css
    ".css-1p6w8j1{width:-webkit-fit-content;width:-moz-fit-content;width:fit-content;grid-template-columns:fit-content(20px) fit-content(10%);}"
  ];
  [@css
    ".css-1jbqfw0{-webkit-text-decoration:var(--18e26iu);text-decoration:var(--18e26iu);}"
  ];
  [@css.classes
    [("css-1p6w8j1", 1, "input.re:4"), ("css-1jbqfw0", 2, "input.re:10")]
  ];
  let cosas = `bold;
  
  CSS.make("css-1p6w8j1", []);
  
  CSS.make(
    "css-1jbqfw0",
    [("--18e26iu", CSS.Types.TextDecoration.toString(cosas))],
  );

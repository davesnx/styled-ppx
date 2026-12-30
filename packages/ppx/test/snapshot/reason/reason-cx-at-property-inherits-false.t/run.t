Plan 4: @property{syntax:"*";inherits:false} is emitted for &-local interpolation
vars (top-level / &:hover / @media) and withheld for descendant-read vars.

  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "@property --mxcado{syntax:\"*\";inherits:false;}"];
  [@css "@property --1yuahhk{syntax:\"*\";inherits:false;}"];
  [@css "@property --dyiul5{syntax:\"*\";inherits:false;}"];
  [@css "@property --1858697{syntax:\"*\";inherits:false;}"];
  [@css "@property --4zk85n{syntax:\"*\";inherits:false;}"];
  [@css ".css-1d3xspk{color:var(--mxcado);}"];
  [@css ".css-m7i3ze:hover{color:var(--1yuahhk);}"];
  [@css "@media (max-width: 768px) {.css-1gc2xoo{color:var(--dyiul5);}}"];
  [@css ".css-axjot2 .child{color:var(--74o8f0);}"];
  [@css
    ".css-4x56ul{color:var(--1qyixhr);}.css-4x56ul .child{color:var(--1qyixhr);}"
  ];
  [@css ".css-1v47izf{--brand:var(--1858697);}"];
  [@css ".css-dh4k7l::placeholder{color:var(--am8lf8);}"];
  [@css ".css-1rtjswg:before{color:var(--qmecig);}"];
  [@css
    ".css-1njxps2{color:var(--1jlmgxr);}.css-1njxps2::before{color:var(--1jlmgxr);}"
  ];
  [@css ".css-10tpw95:focus-visible:not(:disabled){color:var(--4zk85n);}"];
  [@css.classes
    [
      ("css-1d3xspk", 5, "output.ml:3"),
      ("css-m7i3ze", 6, "output.ml:4"),
      ("css-1gc2xoo", 7, "output.ml:5"),
      ("css-axjot2", 8, "output.ml:6"),
      ("css-4x56ul", 9, "output.ml:7"),
      ("css-1v47izf", 10, "output.ml:8"),
      ("css-dh4k7l", 11, "output.ml:9"),
      ("css-1rtjswg", 12, "output.ml:10"),
      ("css-1njxps2", 13, "output.ml:11"),
      ("css-10tpw95", 14, "output.ml:13"),
    ]
  ];
  [@css.bindings
    [
      ("Output.topLevel", "css-1d3xspk"),
      ("Output.hover", "css-m7i3ze"),
      ("Output.media", "css-1gc2xoo"),
      ("Output.descendant", "css-axjot2"),
      ("Output.bundleSpan", "css-4x56ul"),
      ("Output.customFeeder", "css-1v47izf"),
      ("Output.pseudoElement", "css-dh4k7l"),
      ("Output.legacyPseudoElement", "css-1rtjswg"),
      ("Output.mixedPseudo", "css-1njxps2"),
      ("Output.pseudoClassOnly", "css-10tpw95"),
    ]
  ];
  let color = CSS.Types.Color.toString(`hex("3A57FC"));
  let str = "literal";
  let topLevel =
    CSS.make("css-1d3xspk", [("--mxcado", CSS.Types.Color.toString(color))]);
  let hover =
    CSS.make("css-m7i3ze", [("--1yuahhk", CSS.Types.Color.toString(color))]);
  let media =
    CSS.make("css-1gc2xoo", [("--dyiul5", CSS.Types.Color.toString(color))]);
  let descendant =
    CSS.make("css-axjot2", [("--74o8f0", CSS.Types.Color.toString(color))]);
  let bundleSpan =
    CSS.make("css-4x56ul", [("--1qyixhr", CSS.Types.Color.toString(color))]);
  let customFeeder = CSS.make("css-1v47izf", [("--1858697", str)]);
  let pseudoElement =
    CSS.make("css-dh4k7l", [("--am8lf8", CSS.Types.Color.toString(color))]);
  let legacyPseudoElement =
    CSS.make("css-1rtjswg", [("--qmecig", CSS.Types.Color.toString(color))]);
  let mixedPseudo =
    CSS.make(
      "css-1njxps2",
      [("--1jlmgxr", CSS.Types.Color.toString(color))],
    );
  let pseudoClassOnly =
    CSS.make("css-10tpw95", [("--4zk85n", CSS.Types.Color.toString(color))]);

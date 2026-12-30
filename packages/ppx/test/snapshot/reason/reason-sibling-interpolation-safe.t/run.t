Safe look-alikes for the subtree-escaping guard still extract their
interpolation as a custom property (subject is `&` or a descendant of `&`).

  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "@property --w08nna{syntax:\"*\";inherits:false;}"];
  [@css "@property --17dofxk{syntax:\"*\";inherits:false;}"];
  [@css ".css-bxxevz + .css-bxxevz{color:var(--w08nna);}"];
  [@css ".x + .css-14l7xek{color:var(--17dofxk);}"];
  [@css ".css-1r86n9q > * + *{color:var(--10ys39j);}"];
  [@css ".css-1qxevym .child{border-color:var(--1l5tiuv);}"];
  [@css ".css-1qw9vuj + .x{color:red;}"];
  [@css.classes
    [
      ("css-bxxevz", 2, "output.ml:2"),
      ("css-14l7xek", 3, "output.ml:7"),
      ("css-1r86n9q", 4, "output.ml:12"),
      ("css-1qxevym", 5, "output.ml:17"),
      ("css-1qw9vuj", 6, "output.ml:22"),
    ]
  ];
  [@css.bindings
    [
      ("Output.selfSibling", "css-bxxevz"),
      ("Output.siblingBeforeAmpersand", "css-14l7xek"),
      ("Output.childThenSibling", "css-1r86n9q"),
      ("Output.descendant", "css-1qxevym"),
      ("Output.literalSibling", "css-1qw9vuj"),
    ]
  ];
  let color = CSS.Types.Color.toString(`hex("3A57FC"));
  let selfSibling =
    CSS.make("css-bxxevz", [("--w08nna", CSS.Types.Color.toString(color))]);
  let siblingBeforeAmpersand =
    CSS.make(
      "css-14l7xek",
      [("--17dofxk", CSS.Types.Color.toString(color))],
    );
  let childThenSibling =
    CSS.make(
      "css-1r86n9q",
      [("--10ys39j", CSS.Types.Color.toString(color))],
    );
  let descendant =
    CSS.make(
      "css-1qxevym",
      [("--1l5tiuv", CSS.Types.Color.toString(color))],
    );
  let literalSibling = CSS.make("css-1qw9vuj", []);

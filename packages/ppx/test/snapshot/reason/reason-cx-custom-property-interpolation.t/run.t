Custom-property declarations in [%css] accept any string interpolation
verbatim - no Cascading.toString wrap.

  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "@property --goq6hr{syntax:\"*\";inherits:false;}"];
  [@css "@property --1bqoyvs{syntax:\"*\";inherits:false;}"];
  [@css "@property --dosx6h{syntax:\"*\";inherits:false;}"];
  [@css "@property --3mh6bq{syntax:\"*\";inherits:false;}"];
  [@css ".css-rz50a3{--color-link:var(--goq6hr);}"];
  [@css ".css-1unmq8f{--color-link:var(--1bqoyvs);--spacing:var(--dosx6h);}"];
  [@css ".css-15esrv{--token:var(--3mh6bq);}"];
  [@css.classes
    [
      ("css-rz50a3", 4, "output.ml:3"),
      ("css-1unmq8f", 5, "output.ml:7"),
      ("css-15esrv", 6, "output.ml:11"),
    ]
  ];
  [@css.bindings
    [
      ("Output.row", "css-rz50a3"),
      ("Output.theme", "css-1unmq8f"),
      ("Output.dyn", "css-15esrv"),
    ]
  ];
  let colorStr = CSS.Types.Color.toString(`hex("3A57FC"));
  let plainStr = "10px";
  let row = CSS.make("css-rz50a3", [("--goq6hr", colorStr)]);
  let theme =
    CSS.make(
      "css-1unmq8f",
      [("--1bqoyvs", colorStr), ("--dosx6h", plainStr)],
    );
  let dyn = value => CSS.make("css-15esrv", [("--3mh6bq", value)]);

Custom-property names are keyed to the owning [%css] block (its class: module,
scope, binding, content) plus the interpolation path and resolved type. The
two blocks below get distinct var names, so equal local interpolation names in
separately merged styles cannot overwrite each other.

  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "@property --1yhsrb3{syntax:\"*\";inherits:false;}"];
  [@css "@property --12kgq3{syntax:\"*\";inherits:false;}"];
  [@css ".css-1thtlit{background-color:var(--1yhsrb3);}"];
  [@css ".css-10jcxgz:hover{background-color:var(--12kgq3);}"];
  [@css.classes
    [("css-1thtlit", 2, "output.ml:2"), ("css-10jcxgz", 3, "output.ml:6")]
  ];
  [@css.bindings
    [("Output.common", "css-1thtlit"), ("Output.clickable", "css-10jcxgz")]
  ];
  let common = backgroundColor =>
    CSS.make(
      "css-1thtlit",
      [("--1yhsrb3", CSS.Types.Color.toString(backgroundColor))],
    );
  let clickable = backgroundColor =>
    CSS.make(
      "css-10jcxgz",
      [("--12kgq3", CSS.Types.Color.toString(backgroundColor))],
    );

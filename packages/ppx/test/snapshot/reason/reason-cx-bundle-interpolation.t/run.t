Plan 3b: a block's interpolating declarations share one bundle class and one
var per (source-path, runtime-type) across base / :hover / @media variants.

  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "@property --52oor5{syntax:\"*\";inherits:false;}"];
  [@css "@property --19x7e31{syntax:\"*\";inherits:false;}"];
  [@css "@property --13wp2f{syntax:\"*\";inherits:false;}"];
  [@css "@property --17y9mic{syntax:\"*\";inherits:false;}"];
  [@css "@property --12rzgee{syntax:\"*\";inherits:false;}"];
  [@css "@property --1gxnm29{syntax:\"*\";inherits:false;}"];
  [@css
    ".css-1a3u53m{color:var(--52oor5);}.css-1a3u53m:hover{color:var(--52oor5);}@media (max-width: 768px) {.css-1a3u53m{color:var(--52oor5);}}"
  ];
  [@css
    ".css-ua2fpc{display:flex;color:var(--19x7e31);}.css-ua2fpc:hover{color:var(--19x7e31);}"
  ];
  [@css
    ".css-vtla3c{width:var(--13wp2f);}.css-vtla3c:hover{height:var(--17y9mic);}"
  ];
  [@css ".css-fr6eqt{color:red;}.css-fr6eqt:hover{color:var(--12rzgee);}"];
  [@css ".css-3kzcfp{display:flex;}.css-3kzcfp:hover{color:var(--1gxnm29);}"];
  [@css.classes
    [
      ("css-1a3u53m", 6, "output.ml:5"),
      ("css-ua2fpc", 7, "output.ml:16"),
      ("css-vtla3c", 8, "output.ml:24"),
      ("css-fr6eqt", 9, "output.ml:30"),
      ("css-3kzcfp", 10, "output.ml:36"),
    ]
  ];
  [@css.bindings
    [
      ("Output.multiVariant", "css-1a3u53m"),
      ("Output.mixed", "css-ua2fpc"),
      ("Output.twoTypes", "css-vtla3c"),
    ]
  ];
  let color = CSS.Types.Color.toString(`hex("3A57FC"));
  let width = CSS.px(10);
  let multiVariant =
    CSS.make("css-1a3u53m", [("--52oor5", CSS.Types.Color.toString(color))]);
  let mixed =
    CSS.make("css-ua2fpc", [("--19x7e31", CSS.Types.Color.toString(color))]);
  let twoTypes =
    CSS.make(
      "css-vtla3c",
      [
        ("--13wp2f", CSS.Types.Width.toString(width)),
        ("--17y9mic", CSS.Types.Height.toString(width)),
      ],
    );
  let _ =
    CSS.make("css-fr6eqt", [("--12rzgee", CSS.Types.Color.toString(color))]);
  let _ =
    CSS.make("css-3kzcfp", [("--1gxnm29", CSS.Types.Color.toString(color))]);

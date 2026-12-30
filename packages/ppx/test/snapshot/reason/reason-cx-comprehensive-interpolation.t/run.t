Comprehensive test for cx2 interpolation with various property types
  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "@property --1pos7s{syntax:\"*\";inherits:false;}"];
  [@css "@property --n5lvkq{syntax:\"*\";inherits:false;}"];
  [@css "@property --1w06x01{syntax:\"*\";inherits:false;}"];
  [@css "@property --1rgg6tk{syntax:\"*\";inherits:false;}"];
  [@css "@property --od80b2{syntax:\"*\";inherits:false;}"];
  [@css "@property --11eu2bw{syntax:\"*\";inherits:false;}"];
  [@css "@property --rodmxf{syntax:\"*\";inherits:false;}"];
  [@css "@property --ri1nnb{syntax:\"*\";inherits:false;}"];
  [@css "@property --12a8fru{syntax:\"*\";inherits:false;}"];
  [@css "@property --9m5g0q{syntax:\"*\";inherits:false;}"];
  [@css "@property --14rmc1b{syntax:\"*\";inherits:false;}"];
  [@css "@property --qx9ytk{syntax:\"*\";inherits:false;}"];
  [@css "@property --1nnis3k{syntax:\"*\";inherits:false;}"];
  [@css "@property --1n9k0jc{syntax:\"*\";inherits:false;}"];
  [@css "@property --ep7eby{syntax:\"*\";inherits:false;}"];
  [@css "@property --1p8gmzg{syntax:\"*\";inherits:false;}"];
  [@css "@property --1fi7xwo{syntax:\"*\";inherits:false;}"];
  [@css "@property --1i1v779{syntax:\"*\";inherits:false;}"];
  [@css
    ".css-1atc9i8{width:var(--1pos7s);height:var(--n5lvkq);min-width:var(--1w06x01);max-width:var(--1rgg6tk);}"
  ];
  [@css
    ".css-2jnsa{margin-top:var(--od80b2);margin-bottom:var(--od80b2);padding-left:var(--11eu2bw);padding-right:var(--11eu2bw);}"
  ];
  [@css
    ".css-1vvduh6{gap:var(--rodmxf);row-gap:var(--rodmxf);-webkit-column-gap:var(--rodmxf);column-gap:var(--rodmxf);}"
  ];
  [@css
    ".css-prlm23{color:var(--ri1nnb);background-color:var(--ri1nnb);border-top-color:var(--ri1nnb);}"
  ];
  [@css ".css-tn12e4{flex-basis:var(--12a8fru);}"];
  [@css
    ".css-1u8d0gm{grid-row-start:var(--9m5g0q);grid-column-end:var(--14rmc1b);}"
  ];
  [@css ".css-78mvrm{top:var(--qx9ytk);bottom:var(--1nnis3k);}"];
  [@css ".css-4v9jhv{z-index:var(--1n9k0jc);}"];
  [@css
    ".css-1cja7ni{border-top-width:var(--ep7eby);border-width:var(--ep7eby);}"
  ];
  [@css
    ".css-15vp4cq{letter-spacing:var(--1p8gmzg);word-spacing:var(--1fi7xwo);}"
  ];
  [@css ".css-auvbah{width:var(--1i1v779);height:100px;color:red;}"];
  [@css.classes
    [
      ("css-1atc9i8", 18, "output.ml:7"),
      ("css-2jnsa", 19, "output.ml:15"),
      ("css-1vvduh6", 20, "output.ml:23"),
      ("css-prlm23", 21, "output.ml:30"),
      ("css-tn12e4", 22, "output.ml:36"),
      ("css-1u8d0gm", 23, "output.ml:42"),
      ("css-78mvrm", 24, "output.ml:47"),
      ("css-4v9jhv", 25, "output.ml:52"),
      ("css-1cja7ni", 26, "output.ml:58"),
      ("css-15vp4cq", 27, "output.ml:65"),
      ("css-auvbah", 28, "output.ml:70"),
    ]
  ];
  [@css.bindings
    [
      ("Output.test1", "css-1atc9i8"),
      ("Output.test2", "css-2jnsa"),
      ("Output.test3", "css-1vvduh6"),
      ("Output.test4", "css-prlm23"),
      ("Output.test5", "css-tn12e4"),
      ("Output.test6", "css-1u8d0gm"),
      ("Output.test7", "css-78mvrm"),
      ("Output.test8", "css-4v9jhv"),
      ("Output.test9", "css-1cja7ni"),
      ("Output.test10", "css-15vp4cq"),
      ("Output.test11", "css-auvbah"),
    ]
  ];
  let lengthVar = CSS.px(10);
  let colorVar = CSS.red;
  let percentVar = CSS.pct(50.0);
  let autoVar = `auto;
  let test1 =
    CSS.make(
      "css-1atc9i8",
      [
        ("--1pos7s", CSS.Types.Width.toString(lengthVar)),
        ("--n5lvkq", CSS.Types.Height.toString(lengthVar)),
        ("--1w06x01", CSS.Types.MinWidth.toString(lengthVar)),
        ("--1rgg6tk", CSS.Types.MaxWidth.toString(lengthVar)),
      ],
    );
  let test2 =
    CSS.make(
      "css-2jnsa",
      [
        ("--od80b2", CSS.Types.Margin.toString(lengthVar)),
        ("--11eu2bw", CSS.Types.Length.toString(lengthVar)),
      ],
    );
  let test3 =
    CSS.make(
      "css-1vvduh6",
      [("--rodmxf", CSS.Types.Gap.toString(lengthVar))],
    );
  let test4 =
    CSS.make(
      "css-prlm23",
      [("--ri1nnb", CSS.Types.Color.toString(colorVar))],
    );
  let flexBasisVar = CSS.px(100);
  let test5 =
    CSS.make(
      "css-tn12e4",
      [("--12a8fru", CSS.Types.FlexBasis.toString(flexBasisVar))],
    );
  let gridLineVar = `auto;
  let test6 =
    CSS.make(
      "css-1u8d0gm",
      [
        ("--9m5g0q", CSS.Types.GridRowStart.toString(gridLineVar)),
        ("--14rmc1b", CSS.Types.GridColumnEnd.toString(gridLineVar)),
      ],
    );
  let topVar = CSS.px(20);
  let test7 =
    CSS.make(
      "css-78mvrm",
      [
        ("--qx9ytk", CSS.Types.Top.toString(topVar)),
        ("--1nnis3k", CSS.Types.Bottom.toString(topVar)),
      ],
    );
  let zIndexVar = `num(10);
  let test8 =
    CSS.make(
      "css-4v9jhv",
      [("--1n9k0jc", CSS.Types.ZIndex.toString(zIndexVar))],
    );
  let borderWidthVar = `medium;
  let test9 =
    CSS.make(
      "css-1cja7ni",
      [("--ep7eby", CSS.Types.LineWidth.toString(borderWidthVar))],
    );
  let spacingVar = CSS.px(2);
  let test10 =
    CSS.make(
      "css-15vp4cq",
      [
        ("--1p8gmzg", CSS.Types.LetterSpacing.toString(spacingVar)),
        ("--1fi7xwo", CSS.Types.WordSpacing.toString(spacingVar)),
      ],
    );
  let test11 = width =>
    CSS.make("css-auvbah", [("--1i1v779", CSS.Types.Width.toString(width))]);

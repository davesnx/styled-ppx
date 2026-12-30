This test captures the admin-support cx2 regressions from the monorepo: border-side shorthands with interpolated colors, box-shadow array interpolation, and length interpolation inside calc().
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
  [@css "@property --am0clo{syntax:\"*\";inherits:false;}"];
  [@css "@property --147fmm9{syntax:\"*\";inherits:false;}"];
  [@css "@property --10h104z{syntax:\"*\";inherits:false;}"];
  [@css "@property --1wetl4h{syntax:\"*\";inherits:false;}"];
  [@css "@property --ui1d2n{syntax:\"*\";inherits:false;}"];
  [@css ".css-198fw95{border-top:1px solid var(--am0clo);}"];
  [@css ".css-1qkzmo7{border-bottom:1px solid var(--147fmm9);}"];
  [@css ".css-103edrm{border-left:1px solid var(--10h104z);}"];
  [@css ".css-y6lfji{box-shadow:var(--1wetl4h);}"];
  [@css ".css-wb3cbg{height:calc(100vh + var(--ui1d2n));}"];
  [@css.classes
    [
      ("css-198fw95", 5, "input.re:35"),
      ("css-1qkzmo7", 6, "input.re:37"),
      ("css-103edrm", 7, "input.re:39"),
      ("css-y6lfji", 8, "input.re:41"),
      ("css-wb3cbg", 9, "input.re:43"),
    ]
  ];
  [@css.bindings
    [
      ("Input._borderTop", "css-198fw95"),
      ("Input._borderBottom", "css-1qkzmo7"),
      ("Input._borderLeft", "css-103edrm"),
      ("Input._boxShadow1", "css-y6lfji"),
      ("Input._heightPlus", "css-wb3cbg"),
    ]
  ];
  module Alias = {
    module Shadow = {
      type t = CSS.Shadow.t;
    };
  };
  
  module Color = {
    module Border = {
      let line = `rgba((0, 0, 0, `num(0.1)));
      let lineAlpha = `rgba((0, 0, 0, `num(0.05)));
    };
  };
  
  module BoxShadow = {
    let deprecated__elevation1: array(Alias.Shadow.t) = [|
      CSS.Shadow.box(
        ~x=`zero,
        ~y=`zero,
        ~blur=`zero,
        ~spread=`px(1),
        `rgba((0, 0, 0, `num(0.03))),
      ),
      CSS.Shadow.box(
        ~x=`zero,
        ~y=`px(1),
        ~blur=`zero,
        ~spread=`zero,
        `rgba((0, 0, 0, `num(0.06))),
      ),
    |];
  };
  
  let topMenuHeight = `px(56);
  
  let _borderTop =
    CSS.make(
      "css-198fw95",
      [("--am0clo", CSS.Types.Color.toString(Color.Border.line))],
    );
  let _borderBottom =
    CSS.make(
      "css-1qkzmo7",
      [("--147fmm9", CSS.Types.Color.toString(Color.Border.lineAlpha))],
    );
  let _borderLeft =
    CSS.make(
      "css-103edrm",
      [("--10h104z", CSS.Types.Color.toString(Color.Border.lineAlpha))],
    );
  
  let _boxShadow1 =
    CSS.make(
      "css-y6lfji",
      [
        (
          "--1wetl4h",
          CSS.Types.BoxShadows.toString(BoxShadow.deprecated__elevation1),
        ),
      ],
    );
  
  let _heightPlus =
    CSS.make(
      "css-wb3cbg",
      [("--ui1d2n", CSS.Types.Length.toString(topMenuHeight))],
    );

  $ dune build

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

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css "@property --8miik2{syntax:\"*\";inherits:false;}"];
  [@css "@property --1wanbru_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --1wanbru_2{syntax:\"*\";inherits:false;}"];
  [@css "@property --yhxoda_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --yhxoda_2{syntax:\"*\";inherits:false;}"];
  [@css "@property --q80uim{syntax:\"*\";inherits:false;}"];
  [@css "@property --1uqdnl3{syntax:\"*\";inherits:false;}"];
  [@css "@property --pp1cqp_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --pp1cqp_2{syntax:\"*\";inherits:false;}"];
  [@css "@property --pp1cqp_3{syntax:\"*\";inherits:false;}"];
  [@css ".css-14dml0{width:30px;color:var(--8miik2);}"];
  [@css ".css-14saorm{box-shadow:inset 1px 0 0 0 transparent !important;}"];
  [@css
    ".css-tmq1c{box-shadow:1px 0 0 0 var(--1wanbru_1), inset 0 -1px 0 0 var(--1wanbru_2) !important;}"
  ];
  [@css
    ".css-18a9pf0{box-shadow:inset 0 0 0 0 transparent;}.css-18a9pf0:hover{box-shadow:1px 0 0 0 var(--yhxoda_1), inset 0 -1px 0 0 var(--yhxoda_2) !important;}"
  ];
  [@css
    ".css-18100fr{color:var(--q80uim);}.css-18100fr:hover{background-color:var(--1uqdnl3);box-shadow:1px 0 0 0 var(--pp1cqp_1), inset 1px 0 0 0 var(--pp1cqp_2), inset 0 -1px 0 0 var(--pp1cqp_3);}"
  ];
  [@css
    ".css-1m19hlc{flex-grow:1;z-index:1;transition:all 200ms ease 0ms;}.css-1m19hlc.css-1q3icse{min-width:0;max-width:0;opacity:0;overflow:hidden;}"
  ];
  [@css ".css-1ub3o12{transition:transform 0.3s !important;}"];
  [@css
    ".css-anr508{transition:opacity 0.2s ease-in-out, visibility 0.2s ease-in-out;}"
  ];
  [@css.classes
    [
      ("css-14dml0", 10, "input.re:16"),
      ("css-14saorm", 11, "input.re:23"),
      ("css-tmq1c", 12, "input.re:28"),
      ("css-18a9pf0", 13, "input.re:34"),
      ("css-18100fr", 14, "input.re:47"),
      ("css-1m19hlc", 15, "input.re:64"),
      ("css-1ub3o12", 16, "input.re:79"),
      ("css-anr508", 17, "input.re:83"),
    ]
  ];
  [@css.bindings
    [
      ("Input._spaceBeforeColon", "css-14dml0"),
      ("Input._tabInnerFirst", "css-14saorm"),
      ("Input._multiShadowImportant", "css-tmq1c"),
      ("Input._tabTextFirst", "css-18a9pf0"),
      ("Input._tabText", "css-18100fr"),
      ("Input._sidebarClosed", "css-1q3icse"),
      ("Input._sidebar", "css-1m19hlc"),
      ("Input._checkbox", "css-1ub3o12"),
      ("Input._transitions", "css-anr508"),
    ]
  ];
  module Color = {
    module Border = {
      let line = `rgba((0, 0, 0, `num(0.1)));
    };
    module Text = {
      let tertiary = `hex("999999");
      let secondary = `hex("666666");
    };
    module Background = {
      let box_ = `hex("f0f0f0");
    };
  };
  
  let _spaceBeforeColon =
    CSS.make(
      "css-14dml0",
      [("--8miik2", CSS.Types.Color.toString(Color.Text.tertiary))],
    );
  
  let _tabInnerFirst = CSS.make("css-14saorm", []);
  
  let _multiShadowImportant =
    CSS.make(
      "css-tmq1c",
      [
        ("--1wanbru_1", CSS.Types.Color.toString(Color.Border.line)),
        ("--1wanbru_2", CSS.Types.Color.toString(Color.Border.line)),
      ],
    );
  
  let _tabTextFirst =
    CSS.make(
      "css-18a9pf0",
      [
        ("--yhxoda_1", CSS.Types.Color.toString(Color.Border.line)),
        ("--yhxoda_2", CSS.Types.Color.toString(Color.Border.line)),
      ],
    );
  
  let _tabText =
    CSS.make(
      "css-18100fr",
      [
        ("--q80uim", CSS.Types.Color.toString(Color.Text.secondary)),
        ("--1uqdnl3", CSS.Types.Color.toString(Color.Background.box_)),
        ("--pp1cqp_1", CSS.Types.Color.toString(Color.Border.line)),
        ("--pp1cqp_2", CSS.Types.Color.toString(Color.Border.line)),
        ("--pp1cqp_3", CSS.Types.Color.toString(Color.Border.line)),
      ],
    );
  
  let _sidebarClosed = CSS.make("css-1q3icse", []);
  
  let _sidebar = CSS.make("css-1m19hlc", []);
  
  let _checkbox = CSS.make("css-1ub3o12", []);
  
  let _transitions = CSS.make("css-anr508", []);
  
  let _shadow1: CSS.Shadow.t =
    CSS.Shadow.box(~blur=`px(100), `hex("000000"), ~inset=true);
  let _shadow2: array(CSS.Shadow.t) = [|
    CSS.Shadow.box(
      ~x=`zero,
      ~y=`zero,
      ~blur=`px(4),
      `rgba((0, 0, 0, `num(0.1))),
    ),
    CSS.Shadow.box(
      ~x=`zero,
      ~y=`px(6),
      ~blur=`px(15),
      `rgba((0, 0, 0, `num(0.2))),
    ),
  |];

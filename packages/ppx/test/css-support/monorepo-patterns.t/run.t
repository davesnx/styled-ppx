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
  [@css "@property --1cdj55v{syntax:\"*\";inherits:false;}"];
  [@css "@property --18sofd6{syntax:\"*\";inherits:false;}"];
  [@css "@property --1ikityp{syntax:\"*\";inherits:false;}"];
  [@css "@property --qwm3nn{syntax:\"*\";inherits:false;}"];
  [@css "@property --vl7bqs{syntax:\"*\";inherits:false;}"];
  [@css "@property --on1tyv{syntax:\"*\";inherits:false;}"];
  [@css "@property --1lhsgne{syntax:\"*\";inherits:false;}"];
  [@css "@property --17wdzun{syntax:\"*\";inherits:false;}"];
  [@css "@property --1l8rl78{syntax:\"*\";inherits:false;}"];
  [@css "@property --1hgvbmb{syntax:\"*\";inherits:false;}"];
  [@css "@property --ivsngh_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --ivsngh_2{syntax:\"*\";inherits:false;}"];
  [@css "@property --ivsngh_3{syntax:\"*\";inherits:false;}"];
  [@css "@property --1usvg5r_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --1usvg5r_2{syntax:\"*\";inherits:false;}"];
  [@css "@property --1rxgq2c{syntax:\"*\";inherits:false;}"];
  [@css "@property --82tvad{syntax:\"*\";inherits:false;}"];
  [@css "@property --1nq0ymd{syntax:\"*\";inherits:false;}"];
  [@css "@property --wks4qt{syntax:\"*\";inherits:false;}"];
  [@css "@property --17jm2hv{syntax:\"*\";inherits:false;}"];
  [@css "@property --144mbke{syntax:\"*\";inherits:false;}"];
  [@css "@property --zzdyox{syntax:\"*\";inherits:false;}"];
  [@css "@property --1ju30mf{syntax:\"*\";inherits:false;}"];
  [@css "@property --acxwe{syntax:\"*\";inherits:false;}"];
  [@css "@property --1sgj1li{syntax:\"*\";inherits:false;}"];
  [@css "@property --1wvgfom{syntax:\"*\";inherits:false;}"];
  [@css "@property --rjjda0_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --rjjda0_2{syntax:\"*\";inherits:false;}"];
  [@css ".css-2kjh2o{transition:all 200ms ease 0ms;}"];
  [@css ".css-1rgi5zy{transition:all 300ms ease-in-out 0ms;}"];
  [@css ".css-2m61za{transition:opacity 300ms ease-in-out 0ms;}"];
  [@css ".css-1jllh81{transition:left 0.15s;}"];
  [@css ".css-ozw4m{transition:opacity 0.5s ease-in-out;}"];
  [@css
    ".css-1nf2txh{transition:opacity 0.2s ease-in-out, visibility 0.2s ease-in-out;}"
  ];
  [@css
    ".css-1ib67zr{transition:width 200ms ease, height 200ms ease, background-color 200ms ease;}"
  ];
  [@css ".css-100a1zo{transition:transform 0.3s;}"];
  [@css ".css-74uvp{box-shadow:inset 0 -1px 0 0 var(--1cdj55v);}"];
  [@css ".css-hg9hau{box-shadow:inset 1px 0 0 0 var(--18sofd6);}"];
  [@css ".css-jkztwz{box-shadow:inset 0 0 0 1000px var(--1ikityp);}"];
  [@css ".css-10yu15a{box-shadow:inset 0 0 0 0.5px var(--qwm3nn);}"];
  [@css
    ".css-191j9sy{box-shadow:0 0 0 1px var(--vl7bqs), 0 1px 0 0 var(--on1tyv);}"
  ];
  [@css
    ".css-jq0olj{box-shadow:0 0 0 1px var(--1lhsgne), 0 2px 4px 0 var(--17wdzun);}"
  ];
  [@css
    ".css-dc3tdo{box-shadow:0 0 0 1px var(--1l8rl78), 0 3px 18px 0 var(--1hgvbmb);}"
  ];
  [@css
    ".css-t6snd6{box-shadow:1px 0 0 0 var(--ivsngh_1), inset 1px 0 0 0 var(--ivsngh_2), inset 0 -1px 0 0 var(--ivsngh_3);}"
  ];
  [@css
    ".css-1gmivel{box-shadow:inset 0 1px 0 0 var(--1usvg5r_1), inset 0 -1px 0 0 var(--1usvg5r_2);}"
  ];
  [@css ".css-djf4z9{box-shadow:0 1px 3px 0 rgba(0, 0, 0, 0.1);}"];
  [@css ".css-tnkcn5{box-shadow:0px 0px 1px 0 rgba(255, 255, 255, 0.5);}"];
  [@css
    ".css-1tbu25h{box-shadow:0px 1px 1px 0px rgba(49, 46, 29, 0.06), 0px 2px 2px 0px rgba(49, 46, 29, 0.04), 0px 4px 3px 0px rgba(49, 46, 29, 0.02);}"
  ];
  [@css
    ".css-xxbcfw{box-shadow:0 0 0 1px var(--1rxgq2c), 0 3px 18px 0 var(--82tvad);}"
  ];
  [@css ".css-184rg7r{border:1px solid var(--1nq0ymd);}"];
  [@css ".css-6fgt5n{border:0px none transparent;}"];
  [@css ".css-jiwt0{border-top:1px solid var(--wks4qt);}"];
  [@css ".css-1llyv6d{border-bottom:1px solid var(--17jm2hv);}"];
  [@css ".css-5707lp{border-left:1px solid var(--144mbke);}"];
  [@css ".css-1jf443g{border-right:1px solid var(--zzdyox);}"];
  [@css ".css-dkcqz{border:1px dashed var(--1ju30mf);}"];
  [@css ".css-17af0pr{border:1px none var(--acxwe);}"];
  [@css ".css-j4t9w3{outline:1px solid var(--1sgj1li);}"];
  [@css ".css-hqlasa{outline:2px solid var(--1wvgfom);}"];
  [@css
    ".css-12s7vtw{-webkit-animation:helpMenuFadeIn 0.18s ease-in-out forwards;animation:helpMenuFadeIn 0.18s ease-in-out forwards;}"
  ];
  [@css
    ".css-13gny0a{-webkit-animation:helpMenuFadeOut 0.08s ease-out forwards;animation:helpMenuFadeOut 0.08s ease-out forwards;}"
  ];
  [@css
    ".css-far9q3{transition:height 0.5s cubic-bezier(0.25, 0.46, 0.45, 0.94), opacity 0.5s cubic-bezier(0.25, 0.46, 0.45, 0.94);}"
  ];
  [@css
    ".css-1lqfu2o{transition:height 0.6s cubic-bezier(0.4, 0, 0.2, 1), opacity 0.6s cubic-bezier(0.4, 0, 0.2, 1);}"
  ];
  [@css ".css-61xyvv{box-shadow:inset 1px 0 0 0 transparent !important;}"];
  [@css ".css-j8ubio{box-shadow:1px 0 0 0 black !important;}"];
  [@css
    ".css-wlctgh{box-shadow:1px 0 0 0 var(--rjjda0_1), inset 0 -1px 0 0 var(--rjjda0_2) !important;}"
  ];
  [@css ".css-z9jdrb{transition:transform 0.3s !important;}"];
  [@css.classes
    [
      ("css-2kjh2o", 28, "input.re:25"),
      ("css-1rgi5zy", 29, "input.re:26"),
      ("css-2m61za", 30, "input.re:27"),
      ("css-1jllh81", 31, "input.re:30"),
      ("css-ozw4m", 32, "input.re:31"),
      ("css-1nf2txh", 33, "input.re:32"),
      ("css-1ib67zr", 34, "input.re:33"),
      ("css-100a1zo", 35, "input.re:34"),
      ("css-74uvp", 36, "input.re:41"),
      ("css-hg9hau", 37, "input.re:42"),
      ("css-jkztwz", 38, "input.re:43"),
      ("css-10yu15a", 39, "input.re:44"),
      ("css-191j9sy", 40, "input.re:47"),
      ("css-jq0olj", 41, "input.re:48"),
      ("css-dc3tdo", 42, "input.re:49"),
      ("css-t6snd6", 43, "input.re:52"),
      ("css-1gmivel", 44, "input.re:53"),
      ("css-djf4z9", 45, "input.re:56"),
      ("css-tnkcn5", 46, "input.re:57"),
      ("css-1tbu25h", 47, "input.re:58"),
      ("css-xxbcfw", 48, "input.re:59"),
      ("css-184rg7r", 49, "input.re:65"),
      ("css-6fgt5n", 50, "input.re:66"),
      ("css-jiwt0", 51, "input.re:67"),
      ("css-1llyv6d", 52, "input.re:68"),
      ("css-5707lp", 53, "input.re:69"),
      ("css-1jf443g", 54, "input.re:70"),
      ("css-dkcqz", 55, "input.re:71"),
      ("css-17af0pr", 56, "input.re:72"),
      ("css-j4t9w3", 57, "input.re:78"),
      ("css-hqlasa", 58, "input.re:79"),
      ("css-12s7vtw", 59, "input.re:85"),
      ("css-13gny0a", 60, "input.re:86"),
      ("css-far9q3", 61, "input.re:92"),
      ("css-1lqfu2o", 62, "input.re:93"),
      ("css-61xyvv", 63, "input.re:100"),
      ("css-j8ubio", 64, "input.re:101"),
      ("css-wlctgh", 65, "input.re:102"),
      ("css-z9jdrb", 66, "input.re:105"),
    ]
  ];
  module Color = {
    module Border = {
      let line = `rgba((0, 0, 0, `num(0.1)));
      let lineAlpha = `rgba((0, 0, 0, `num(0.05)));
      let accent = `rgba((0, 0, 255, `num(0.5)));
    };
    module Shadow = {
      let elevation1 = `rgba((0, 0, 0, `num(0.03)));
      let elevation1Bottom = `rgba((0, 0, 0, `num(0.06)));
      let elevation2 = `rgba((0, 0, 0, `num(0.1)));
      let border = `rgba((0, 0, 0, `num(0.08)));
      let elevation3 = `rgba((0, 0, 0, `num(0.15)));
      let flag = `rgba((0, 0, 0, `num(0.2)));
    };
    module Background = {
      let selectedMuted = `hex("f5f5f5");
    };
  };
  
  CSS.make("css-2kjh2o", []);
  CSS.make("css-1rgi5zy", []);
  CSS.make("css-2m61za", []);
  
  CSS.make("css-1jllh81", []);
  CSS.make("css-ozw4m", []);
  CSS.make("css-1nf2txh", []);
  CSS.make("css-1ib67zr", []);
  CSS.make("css-100a1zo", []);
  
  CSS.make(
    "css-74uvp",
    [("--1cdj55v", CSS.Types.Color.toString(Color.Border.lineAlpha))],
  );
  CSS.make(
    "css-hg9hau",
    [("--18sofd6", CSS.Types.Color.toString(Color.Border.line))],
  );
  CSS.make(
    "css-jkztwz",
    [("--1ikityp", CSS.Types.Color.toString(Color.Background.selectedMuted))],
  );
  CSS.make(
    "css-10yu15a",
    [("--qwm3nn", CSS.Types.Color.toString(Color.Shadow.flag))],
  );
  
  CSS.make(
    "css-191j9sy",
    [
      ("--vl7bqs", CSS.Types.Color.toString(Color.Shadow.elevation1)),
      ("--on1tyv", CSS.Types.Color.toString(Color.Shadow.elevation1Bottom)),
    ],
  );
  CSS.make(
    "css-jq0olj",
    [
      ("--1lhsgne", CSS.Types.Color.toString(Color.Shadow.border)),
      ("--17wdzun", CSS.Types.Color.toString(Color.Shadow.elevation2)),
    ],
  );
  CSS.make(
    "css-dc3tdo",
    [
      ("--1l8rl78", CSS.Types.Color.toString(Color.Shadow.border)),
      ("--1hgvbmb", CSS.Types.Color.toString(Color.Shadow.elevation3)),
    ],
  );
  
  CSS.make(
    "css-t6snd6",
    [
      ("--ivsngh_1", CSS.Types.Color.toString(Color.Border.line)),
      ("--ivsngh_2", CSS.Types.Color.toString(Color.Border.line)),
      ("--ivsngh_3", CSS.Types.Color.toString(Color.Border.line)),
    ],
  );
  CSS.make(
    "css-1gmivel",
    [
      ("--1usvg5r_1", CSS.Types.Color.toString(Color.Border.line)),
      ("--1usvg5r_2", CSS.Types.Color.toString(Color.Border.line)),
    ],
  );
  
  CSS.make("css-djf4z9", []);
  CSS.make("css-tnkcn5", []);
  CSS.make("css-1tbu25h", []);
  CSS.make(
    "css-xxbcfw",
    [
      ("--1rxgq2c", CSS.Types.Color.toString(Color.Shadow.elevation1)),
      ("--82tvad", CSS.Types.Color.toString(Color.Shadow.elevation3)),
    ],
  );
  
  CSS.make(
    "css-184rg7r",
    [("--1nq0ymd", CSS.Types.Color.toString(Color.Border.line))],
  );
  CSS.make("css-6fgt5n", []);
  CSS.make(
    "css-jiwt0",
    [("--wks4qt", CSS.Types.Color.toString(Color.Border.line))],
  );
  CSS.make(
    "css-1llyv6d",
    [("--17jm2hv", CSS.Types.Color.toString(Color.Border.line))],
  );
  CSS.make(
    "css-5707lp",
    [("--144mbke", CSS.Types.Color.toString(Color.Border.line))],
  );
  CSS.make(
    "css-1jf443g",
    [("--zzdyox", CSS.Types.Color.toString(Color.Border.line))],
  );
  CSS.make(
    "css-dkcqz",
    [("--1ju30mf", CSS.Types.Color.toString(Color.Border.line))],
  );
  CSS.make(
    "css-17af0pr",
    [("--acxwe", CSS.Types.Color.toString(Color.Border.line))],
  );
  
  CSS.make(
    "css-j4t9w3",
    [("--1sgj1li", CSS.Types.Color.toString(Color.Border.line))],
  );
  CSS.make(
    "css-hqlasa",
    [("--1wvgfom", CSS.Types.Color.toString(Color.Border.accent))],
  );
  
  CSS.make("css-12s7vtw", []);
  CSS.make("css-13gny0a", []);
  
  CSS.make("css-far9q3", []);
  CSS.make("css-1lqfu2o", []);
  
  CSS.make("css-61xyvv", []);
  CSS.make("css-j8ubio", []);
  CSS.make(
    "css-wlctgh",
    [
      ("--rjjda0_1", CSS.Types.Color.toString(Color.Border.line)),
      ("--rjjda0_2", CSS.Types.Color.toString(Color.Border.line)),
    ],
  );
  
  CSS.make("css-z9jdrb", []);
  
  let _shadow1: CSS.Shadow.box =
    CSS.Shadow.box(~blur=`px(100), `hex("000000"), ~inset=true);
  let _shadow2: array(CSS.Shadow.box) = [|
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

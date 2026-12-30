Interpolation native PPX transformations are checked as a cram snapshot.

  $ cat > dune-project << EOF
  > (lang dune 3.10)
  > EOF

  $ cat > dune << EOF
  > (executable
  >  (name input)
  >  (libraries styled-ppx.native)
  >  (preprocess (pps styled-ppx -- -no-merge)))
  > EOF

  $ dune build

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css "@property --ng9h86{syntax:\"*\";inherits:false;}"];
  [@css "@property --1k6imh4{syntax:\"*\";inherits:false;}"];
  [@css "@property --fp9ycj{syntax:\"*\";inherits:false;}"];
  [@css "@property --1p7dmjs{syntax:\"*\";inherits:false;}"];
  [@css "@property --dlqapg{syntax:\"*\";inherits:false;}"];
  [@css "@property --3t7v5b{syntax:\"*\";inherits:false;}"];
  [@css "@property --13z193u{syntax:\"*\";inherits:false;}"];
  [@css "@property --ezl748{syntax:\"*\";inherits:false;}"];
  [@css "@property --r4hpt9{syntax:\"*\";inherits:false;}"];
  [@css "@property --1ljrj06{syntax:\"*\";inherits:false;}"];
  [@css "@property --8kfz0s{syntax:\"*\";inherits:false;}"];
  [@css "@property --259rvo{syntax:\"*\";inherits:false;}"];
  [@css "@property --1709i11{syntax:\"*\";inherits:false;}"];
  [@css "@property --11e3v1a{syntax:\"*\";inherits:false;}"];
  [@css "@property --2aer6m{syntax:\"*\";inherits:false;}"];
  [@css "@property --1j5s6e{syntax:\"*\";inherits:false;}"];
  [@css "@property --52gu8c{syntax:\"*\";inherits:false;}"];
  [@css "@property --1xuk5er{syntax:\"*\";inherits:false;}"];
  [@css "@property --8mipuk{syntax:\"*\";inherits:false;}"];
  [@css "@property --1uo0jzr{syntax:\"*\";inherits:false;}"];
  [@css "@property --ln6c8k{syntax:\"*\";inherits:false;}"];
  [@css "@property --1amo0kl{syntax:\"*\";inherits:false;}"];
  [@css "@property --6o8rgp{syntax:\"*\";inherits:false;}"];
  [@css "@property --tg3ujx{syntax:\"*\";inherits:false;}"];
  [@css "@property --39wqah{syntax:\"*\";inherits:false;}"];
  [@css "@property --wc71f8{syntax:\"*\";inherits:false;}"];
  [@css "@property --5fps2p{syntax:\"*\";inherits:false;}"];
  [@css "@property --1mgyzr2{syntax:\"*\";inherits:false;}"];
  [@css "@property --1k48274{syntax:\"*\";inherits:false;}"];
  [@css "@property --16z09ke{syntax:\"*\";inherits:false;}"];
  [@css "@property --4t42m2{syntax:\"*\";inherits:false;}"];
  [@css "@property --1wmxh1o{syntax:\"*\";inherits:false;}"];
  [@css "@property --mzagp8{syntax:\"*\";inherits:false;}"];
  [@css "@property --14tvc4x{syntax:\"*\";inherits:false;}"];
  [@css "@property --geyujc{syntax:\"*\";inherits:false;}"];
  [@css "@property --n2vmps{syntax:\"*\";inherits:false;}"];
  [@css "@property --a4sod6{syntax:\"*\";inherits:false;}"];
  [@css ".css-jb4at5{color:var(--ng9h86);}"];
  [@css ".css-d2deh5{margin:var(--1k6imh4) var(--fp9ycj);}"];
  [@css ".css-em37ef{padding:var(--1p7dmjs) 0px;}"];
  [@css ".css-1njbflk{border:1px solid var(--dlqapg);}"];
  [@css ".css-1jrl9kr{outline:1px solid var(--3t7v5b);}"];
  [@css ".css-uldtr7{border-bottom:0px solid var(--13z193u);}"];
  [@css ".css-1384g7e{width:var(--ezl748);}"];
  [@css ".css-b5w0rz{max-width:var(--r4hpt9);}"];
  [@css ".css-11ssj45{height:var(--1ljrj06);}"];
  [@css ".css-15bwwf3{border-radius:var(--8kfz0s);}"];
  [@css ".css-11tilp6{font-size:var(--259rvo);}"];
  [@css ".css-w7upu0{font-family:var(--1709i11);}"];
  [@css ".css-1kjs598{line-height:var(--11e3v1a);}"];
  [@css ".css-li2u9n{z-index:var(--2aer6m);}"];
  [@css ".css-i5wcm{left:var(--1j5s6e);}"];
  [@css ".css-1xeht0w{text-decoration-color:var(--52gu8c);}"];
  [@css ".css-5g83my{background-image:var(--1xuk5er);}"];
  [@css
    ".css-118lz9h{-webkit-mask-image:var(--8mipuk);mask-image:var(--8mipuk);}"
  ];
  [@css
    ".css-1qzv1n9{text-shadow:var(--1uo0jzr) var(--ln6c8k) var(--1amo0kl) var(--6o8rgp);}"
  ];
  [@css ".css-1ngla5f{color:var(--tg3ujx);}"];
  [@css
    ".css-rka5mf{box-shadow:var(--39wqah) var(--wc71f8) var(--5fps2p) var(--1mgyzr2) var(--1k48274);}"
  ];
  [@css ".css-143pgrc{box-shadow:10px 10px 0px var(--16z09ke) var(--4t42m2);}"];
  [@css ".css-36qn1x{box-shadow:var(--1wmxh1o);}"];
  [@css ".css-wcap5s{box-shadow:none;}"];
  [@css ".css-memgd{text-overflow:var(--mzagp8);}"];
  [@css ".css-4w241t{transition-duration:500ms;}"];
  [@css ".css-1748zh{transition-duration:var(--14tvc4x);}"];
  [@css
    ".css-1ksiiip{-webkit-animation-play-state:var(--geyujc);animation-play-state:var(--geyujc);}"
  ];
  [@css
    ".css-3f5luw{-webkit-animation-play-state:paused;animation-play-state:paused;}"
  ];
  [@css
    ".css-ea6wuj{-webkit-column-gap:var(--n2vmps);column-gap:var(--n2vmps);}"
  ];
  [@css ".css-1msid09{-webkit-text-fill-color:var(--a4sod6);}"];
  [@css.classes
    [
      ("css-jb4at5", 37, "input.re:52"),
      ("css-d2deh5", 38, "input.re:53"),
      ("css-em37ef", 39, "input.re:55"),
      ("css-1njbflk", 40, "input.re:56"),
      ("css-1jrl9kr", 41, "input.re:57"),
      ("css-uldtr7", 42, "input.re:58"),
      ("css-1384g7e", 43, "input.re:59"),
      ("css-b5w0rz", 44, "input.re:60"),
      ("css-11ssj45", 45, "input.re:61"),
      ("css-15bwwf3", 46, "input.re:62"),
      ("css-11tilp6", 47, "input.re:63"),
      ("css-w7upu0", 48, "input.re:64"),
      ("css-1kjs598", 49, "input.re:65"),
      ("css-li2u9n", 50, "input.re:66"),
      ("css-i5wcm", 51, "input.re:67"),
      ("css-1xeht0w", 52, "input.re:68"),
      ("css-5g83my", 53, "input.re:69"),
      ("css-118lz9h", 54, "input.re:70"),
      ("css-1qzv1n9", 55, "input.re:71"),
      ("css-1ngla5f", 56, "input.re:72"),
      ("css-rka5mf", 57, "input.re:73"),
      ("css-143pgrc", 58, "input.re:74"),
      ("css-36qn1x", 59, "input.re:75"),
      ("css-wcap5s", 60, "input.re:76"),
      ("css-memgd", 61, "input.re:77"),
      ("css-4w241t", 62, "input.re:78"),
      ("css-1748zh", 63, "input.re:79"),
      ("css-1ksiiip", 64, "input.re:80"),
      ("css-3f5luw", 65, "input.re:81"),
      ("css-ea6wuj", 66, "input.re:82"),
      ("css-1msid09", 67, "input.re:83"),
    ]
  ];
  module Size = {
    let big = `px(24);
    let small = `px(8);
    let px30 = `px(30);
  };
  
  module Color = {
    module Border = {
      let alpha = CSS.rgba(0, 0, 0, `num(0.4));
    };
  
    let red = "red";
  };
  
  module Theme = {
    let blue = CSS.hex("00f");
  };
  
  module BoxShadow = {
    let elevation = [|
      CSS.Shadow.box(~x=`px(1), ~y=`px(2), ~blur=`px(3), CSS.hex("000")),
    |];
  };
  
  let mono100 = CSS.hex("fefefe");
  let width = `px(100);
  let max = `px(200);
  let height = `px(80);
  let border = `px(4);
  let font = `px(16);
  let mono: array(CSS.Types.FontFamilyName.t) = [|`quoted("Mono")|];
  let lh = `abs(1.5);
  let zLevel = `num(10);
  let left = `px(12);
  let decorationColor = CSS.hex("ccc");
  let wat = `url("background.png");
  let externalImageUrl = `url("mask.svg");
  let h = `px(1);
  let v = `px(2);
  let blur = `px(3);
  let spread = `px(4);
  let color = CSS.hex("000");
  let clip = `clip;
  let duration = `ms(200);
  let state = `running;
  
  let _ =
    CSS.make(
      "css-jb4at5",
      [("--ng9h86", CSS.Types.Color.toString(mono100))],
    );
  let _ =
    CSS.make(
      "css-d2deh5",
      [
        ("--1k6imh4", CSS.Types.Margin.toString(Size.big)),
        ("--fp9ycj", CSS.Types.Margin.toString(Size.small)),
      ],
    );
  let _ =
    CSS.make(
      "css-jb4at5",
      [("--ng9h86", CSS.Types.Color.toString(mono100))],
    );
  let _ =
    CSS.make(
      "css-em37ef",
      [("--1p7dmjs", CSS.Types.Padding.toString(Size.small))],
    );
  let _ =
    CSS.make(
      "css-1njbflk",
      [("--dlqapg", CSS.Types.Color.toString(Color.Border.alpha))],
    );
  let _ =
    CSS.make(
      "css-1jrl9kr",
      [("--3t7v5b", CSS.Types.Color.toString(Color.Border.alpha))],
    );
  let _ =
    CSS.make(
      "css-uldtr7",
      [("--13z193u", CSS.Types.Color.toString(Color.Border.alpha))],
    );
  let _ =
    CSS.make("css-1384g7e", [("--ezl748", CSS.Types.Width.toString(width))]);
  let _ =
    CSS.make("css-b5w0rz", [("--r4hpt9", CSS.Types.MaxWidth.toString(max))]);
  let _ =
    CSS.make(
      "css-11ssj45",
      [("--1ljrj06", CSS.Types.Height.toString(height))],
    );
  let _ =
    CSS.make(
      "css-15bwwf3",
      [("--8kfz0s", CSS.Types.BorderRadius.toString(border))],
    );
  let _ =
    CSS.make(
      "css-11tilp6",
      [("--259rvo", CSS.Types.FontSize.toString(font))],
    );
  let _ =
    CSS.make(
      "css-w7upu0",
      [("--1709i11", CSS.Types.FontFamilies.toString(mono))],
    );
  let _ =
    CSS.make(
      "css-1kjs598",
      [("--11e3v1a", CSS.Types.LineHeight.toString(lh))],
    );
  let _ =
    CSS.make(
      "css-li2u9n",
      [("--2aer6m", CSS.Types.ZIndex.toString(zLevel))],
    );
  let _ =
    CSS.make("css-i5wcm", [("--1j5s6e", CSS.Types.Left.toString(left))]);
  let _ =
    CSS.make(
      "css-1xeht0w",
      [("--52gu8c", CSS.Types.Color.toString(decorationColor))],
    );
  let _ =
    CSS.make(
      "css-5g83my",
      [("--1xuk5er", CSS.Types.BackgroundImage.toString(wat))],
    );
  let _ =
    CSS.make(
      "css-118lz9h",
      [("--8mipuk", CSS.Types.MaskImage.toString(externalImageUrl))],
    );
  let _ =
    CSS.make(
      "css-1qzv1n9",
      [
        ("--1uo0jzr", CSS.Types.Length.toString(h)),
        ("--ln6c8k", CSS.Types.Length.toString(v)),
        ("--1amo0kl", CSS.Types.Length.toString(blur)),
        ("--6o8rgp", CSS.Types.Color.toString(color)),
      ],
    );
  let _ =
    CSS.make(
      "css-1ngla5f",
      [("--tg3ujx", CSS.Types.Color.toString(Theme.blue))],
    );
  let _ =
    CSS.make(
      "css-rka5mf",
      [
        ("--39wqah", CSS.Types.Length.toString(h)),
        ("--wc71f8", CSS.Types.Length.toString(v)),
        ("--5fps2p", CSS.Types.Length.toString(blur)),
        ("--1mgyzr2", CSS.Types.Length.toString(spread)),
        ("--1k48274", CSS.Types.Color.toString(color)),
      ],
    );
  let _ =
    CSS.make(
      "css-143pgrc",
      [
        ("--16z09ke", CSS.Types.Length.toString(spread)),
        ("--4t42m2", CSS.Types.Color.toString(color)),
      ],
    );
  let _ =
    CSS.make(
      "css-36qn1x",
      [("--1wmxh1o", CSS.Types.BoxShadows.toString(BoxShadow.elevation))],
    );
  let _ = CSS.make("css-wcap5s", []);
  let _ =
    CSS.make(
      "css-memgd",
      [("--mzagp8", CSS.Types.TextOverflow.toString(clip))],
    );
  let _ = CSS.make("css-4w241t", []);
  let _ =
    CSS.make(
      "css-1748zh",
      [("--14tvc4x", CSS.Types.TransitionDuration.toString(duration))],
    );
  let _ =
    CSS.make(
      "css-1ksiiip",
      [("--geyujc", CSS.Types.AnimationPlayState.toString(state))],
    );
  let _ = CSS.make("css-3f5luw", []);
  let _ =
    CSS.make(
      "css-ea6wuj",
      [("--n2vmps", CSS.Types.Gap.toString(Size.px30))],
    );
  let _ =
    CSS.make(
      "css-1msid09",
      [("--a4sod6", CSS.Types.WebkitTextFillColor.toString(Color.red))],
    );

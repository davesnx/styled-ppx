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

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css "@property --832a0d{syntax:\"*\";inherits:false;}"];
  [@css "@property --lbfuiv{syntax:\"*\";inherits:false;}"];
  [@css "@property --wowz0q{syntax:\"*\";inherits:false;}"];
  [@css "@property --xp8xy9{syntax:\"*\";inherits:false;}"];
  [@css "@property --1gp38du{syntax:\"*\";inherits:false;}"];
  [@css "@property --bf8y77{syntax:\"*\";inherits:false;}"];
  [@css "@property --kwyrug{syntax:\"*\";inherits:false;}"];
  [@css "@property --18uccqm{syntax:\"*\";inherits:false;}"];
  [@css "@property --1hnhy1{syntax:\"*\";inherits:false;}"];
  [@css "@property --14m9hmq{syntax:\"*\";inherits:false;}"];
  [@css "@property --1ks414u{syntax:\"*\";inherits:false;}"];
  [@css ".css-10931kw{scroll-behavior:auto;}"];
  [@css ".css-vb1oh5{scroll-behavior:smooth;}"];
  [@css ".css-p9wc4v{overflow-anchor:none;}"];
  [@css ".css-aycdjr{overflow-anchor:auto;}"];
  [@css ".css-lkq5wc{-moz-appearance:textfield;}"];
  [@css ".css-1n1cxr5{-webkit-appearance:none;}"];
  [@css ".css-wj71qr{-webkit-box-orient:vertical;}"];
  [@css ".css-oyfsxg{-webkit-line-clamp:2;}"];
  [@css ".css-ph83cf{-webkit-overflow-scrolling:touch;}"];
  [@css ".css-1u1j8en{-webkit-tap-highlight-color:transparent;}"];
  [@css ".css-cn94vr{-webkit-text-fill-color:var(--832a0d);}"];
  [@css ".css-wpsqgr{-webkit-animation:none;animation:none;}"];
  [@css
    ".css-1n25g6x{-webkit-appearance:none;-moz-appearance:none;-ms-appearance:none;appearance:none;}"
  ];
  [@css ".css-ab9kkl{aspect-ratio:21 / 8;}"];
  [@css ".css-1uk3frv{background-color:var(--lbfuiv);}"];
  [@css ".css-193xsn8{border:none;}"];
  [@css ".css-8u54kf{border:1px;}"];
  [@css ".css-1937d8i{border:thin;}"];
  [@css ".css-1sxpu00{border:1px solid;}"];
  [@css ".css-hdf9kg{border:thin dashed;}"];
  [@css ".css-1femd40{border:1px solid black;}"];
  [@css ".css-jzawvk{border:thin dashed red;}"];
  [@css ".css-1ogktew{border:2px dotted #333;}"];
  [@css ".css-121wv7d{border:medium double blue;}"];
  [@css ".css-19m31i0{bottom:unset;}"];
  [@css ".css-wcap5s{box-shadow:none;}"];
  [@css ".css-fzlh9z{break-inside:avoid;}"];
  [@css ".css-1tux3lk{caret-color:#e15a46;}"];
  [@css ".css-d1k4m6{color:inherit;}"];
  [@css ".css-p9ivgn{color:var(--color-link);}"];
  [@css ".css-pcqfts{-webkit-column-width:125px;column-width:125px;}"];
  [@css ".css-1375p0m{-webkit-column-width:auto;column-width:auto;}"];
  [@css ".css-6ikf52{counter-increment:ol;}"];
  [@css ".css-umd9nc{counter-reset:ol;}"];
  [@css ".css-nawhja{display:-webkit-box;}"];
  [@css ".css-1ih6mwh{display:contents;}"];
  [@css ".css-14t94kc{display:table;}"];
  [@css ".css-r9wwc6{fill:var(--wowz0q);}"];
  [@css ".css-1e267vh{fill:currentColor;}"];
  [@css ".css-1m0fyio{gap:4px;}"];
  [@css ".css-vj8wqe{grid-column-end:span 2;}"];
  [@css ".css-1ot0vnb{-ms-grid-column:unset;grid-column:unset;}"];
  [@css ".css-rdwtm2{-ms-grid-row:unset;grid-row:unset;}"];
  [@css ".css-o76glj{grid-template-columns:max-content max-content;}"];
  [@css
    ".css-k0iv6e{grid-template-columns:minmax(10px, auto) fit-content(20px) fit-content(20px);}"
  ];
  [@css
    ".css-1bq2sgy{grid-template-columns:minmax(51px, auto) fit-content(20px) fit-content(20px);}"
  ];
  [@css ".css-w2okg6{grid-template-columns:repeat(2, auto);}"];
  [@css ".css-1s4x2gg{grid-template-columns:repeat(3, auto);}"];
  [@css
    ".css-9etxny{height:-webkit-fit-content;height:-moz-fit-content;height:fit-content;}"
  ];
  [@css ".css-136q650{justify-items:start;}"];
  [@css ".css-1uypsva{justify-self:unset;}"];
  [@css ".css-1eb34fw{left:unset;}"];
  [@css
    ".css-14pdhid{-webkit-mask-image:var(--xp8xy9);mask-image:var(--xp8xy9);}"
  ];
  [@css
    ".css-70s9bo{-webkit-mask-position:center center;mask-position:center center;}"
  ];
  [@css ".css-1gts0lu{-webkit-mask-repeat:no-repeat;mask-repeat:no-repeat;}"];
  [@css
    ".css-ywqds1{max-width:-webkit-max-content;max-width:-moz-max-content;max-width:max-content;}"
  ];
  [@css ".css-1tpyopq{outline:none;}"];
  [@css ".css-1gvwe3j{position:unset;}"];
  [@css ".css-1dgh5wz{resize:none;}"];
  [@css ".css-1bbyivf{right:calc(50% - 4px);}"];
  [@css ".css-160rpop{stroke-opacity:0;}"];
  [@css ".css-1v9riyr{stroke:var(--1gp38du);}"];
  [@css ".css-1fsw8y5{top:calc(50% - 1px);}"];
  [@css ".css-vikkth{top:unset;}"];
  [@css ".css-1ch0aka{touch-action:none;}"];
  [@css ".css-7qz130{touch-action:pan-x pan-y;}"];
  [@css ".css-1eg12h{transform-origin:center bottom;}"];
  [@css ".css-1sqm1p7{transform-origin:center left;}"];
  [@css ".css-6xita2{transform-origin:center right;}"];
  [@css ".css-1to3bdm{transform-origin:2px;}"];
  [@css ".css-1whn6oh{transform-origin:bottom;}"];
  [@css ".css-1085y9f{transform-origin:3cm 2px;}"];
  [@css ".css-kwhfmf{transform-origin:left 2px;}"];
  [@css ".css-10duwro{transform-origin:center top;}"];
  [@css
    ".css-lpf7s2{-webkit-transform:none;-moz-transform:none;-ms-transform:none;transform:none;}"
  ];
  [@css
    ".css-phuui8{width:-webkit-fit-content;width:-moz-fit-content;width:fit-content;}"
  ];
  [@css
    ".css-1ndort2{width:-webkit-max-content;width:-moz-max-content;width:max-content;}"
  ];
  [@css ".css-t0pmg1{transition-delay:240ms;}"];
  [@css
    ".css-e31k8y{-webkit-animation-duration:150ms;animation-duration:150ms;}"
  ];
  [@css ".css-1l49kwo{border-width:thin;}"];
  [@css ".css-um578t{outline-width:medium;}"];
  [@css ".css-19yozsh{outline:medium solid red;}"];
  [@css ".css-1gfpkrm{overflow:var(--bf8y77);}"];
  [@css ".css-6i1mj6{overflow:hidden;}"];
  [@css ".css-1s5ovad{overflow-y:var(--kwyrug);}"];
  [@css ".css-1gpnijm{overflow-x:hidden;}"];
  [@css ".css-7skajs{overflow-block:hidden;}"];
  [@css ".css-1rk5c77{overflow-block:var(--18uccqm);}"];
  [@css ".css-10wvenl{overflow-inline:var(--1hnhy1);}"];
  [@css
    ".css-1pove5k{background-image:linear-gradient(84deg, #F80 0%, rgba(255, 255, 255, 0.8) 50%, #2A97FF 100%);}"
  ];
  [@css ".css-rpmrwr{aspect-ratio:16 / 9;}"];
  [@css ".css-ix8vqg{right:var(--14m9hmq);bottom:var(--1ks414u);}"];
  [@css.classes
    [
      ("css-10931kw", 11, "input.re:2"),
      ("css-vb1oh5", 12, "input.re:3"),
      ("css-p9wc4v", 13, "input.re:6"),
      ("css-aycdjr", 14, "input.re:7"),
      ("css-lkq5wc", 15, "input.re:9"),
      ("css-1n1cxr5", 16, "input.re:10"),
      ("css-wj71qr", 17, "input.re:11"),
      ("css-oyfsxg", 18, "input.re:23"),
      ("css-ph83cf", 19, "input.re:24"),
      ("css-1u1j8en", 20, "input.re:25"),
      ("css-cn94vr", 21, "input.re:26"),
      ("css-wpsqgr", 22, "input.re:27"),
      ("css-1n25g6x", 23, "input.re:28"),
      ("css-ab9kkl", 24, "input.re:29"),
      ("css-1uk3frv", 25, "input.re:32"),
      ("css-193xsn8", 26, "input.re:36"),
      ("css-8u54kf", 27, "input.re:38"),
      ("css-1937d8i", 28, "input.re:39"),
      ("css-1sxpu00", 29, "input.re:41"),
      ("css-hdf9kg", 30, "input.re:42"),
      ("css-1femd40", 31, "input.re:44"),
      ("css-jzawvk", 32, "input.re:45"),
      ("css-1ogktew", 33, "input.re:46"),
      ("css-121wv7d", 34, "input.re:47"),
      ("css-19m31i0", 35, "input.re:48"),
      ("css-wcap5s", 36, "input.re:49"),
      ("css-fzlh9z", 37, "input.re:50"),
      ("css-1tux3lk", 38, "input.re:51"),
      ("css-d1k4m6", 39, "input.re:52"),
      ("css-p9ivgn", 40, "input.re:53"),
      ("css-pcqfts", 41, "input.re:54"),
      ("css-1375p0m", 42, "input.re:55"),
      ("css-6ikf52", 43, "input.re:56"),
      ("css-umd9nc", 44, "input.re:57"),
      ("css-nawhja", 45, "input.re:58"),
      ("css-1ih6mwh", 46, "input.re:59"),
      ("css-14t94kc", 47, "input.re:60"),
      ("css-r9wwc6", 48, "input.re:61"),
      ("css-1e267vh", 49, "input.re:62"),
      ("css-1m0fyio", 50, "input.re:63"),
      ("css-vj8wqe", 51, "input.re:64"),
      ("css-1ot0vnb", 52, "input.re:65"),
      ("css-rdwtm2", 53, "input.re:66"),
      ("css-o76glj", 54, "input.re:67"),
      ("css-k0iv6e", 55, "input.re:69"),
      ("css-1bq2sgy", 56, "input.re:72"),
      ("css-w2okg6", 57, "input.re:74"),
      ("css-1s4x2gg", 58, "input.re:75"),
      ("css-9etxny", 59, "input.re:76"),
      ("css-136q650", 60, "input.re:77"),
      ("css-1uypsva", 61, "input.re:78"),
      ("css-1eb34fw", 62, "input.re:79"),
      ("css-14pdhid", 63, "input.re:81"),
      ("css-70s9bo", 64, "input.re:82"),
      ("css-1gts0lu", 65, "input.re:83"),
      ("css-ywqds1", 66, "input.re:84"),
      ("css-1tpyopq", 67, "input.re:85"),
      ("css-1gvwe3j", 68, "input.re:87"),
      ("css-1dgh5wz", 69, "input.re:88"),
      ("css-1bbyivf", 70, "input.re:89"),
      ("css-160rpop", 71, "input.re:91"),
      ("css-1v9riyr", 72, "input.re:92"),
      ("css-1fsw8y5", 73, "input.re:93"),
      ("css-vikkth", 74, "input.re:94"),
      ("css-1ch0aka", 75, "input.re:95"),
      ("css-7qz130", 76, "input.re:96"),
      ("css-1eg12h", 77, "input.re:97"),
      ("css-1sqm1p7", 78, "input.re:98"),
      ("css-6xita2", 79, "input.re:99"),
      ("css-1to3bdm", 80, "input.re:100"),
      ("css-1whn6oh", 81, "input.re:101"),
      ("css-1085y9f", 82, "input.re:102"),
      ("css-kwhfmf", 83, "input.re:103"),
      ("css-10duwro", 84, "input.re:104"),
      ("css-lpf7s2", 85, "input.re:105"),
      ("css-phuui8", 86, "input.re:107"),
      ("css-1ndort2", 87, "input.re:108"),
      ("css-t0pmg1", 88, "input.re:110"),
      ("css-e31k8y", 89, "input.re:111"),
      ("css-1l49kwo", 90, "input.re:115"),
      ("css-um578t", 91, "input.re:116"),
      ("css-19yozsh", 92, "input.re:117"),
      ("css-1gfpkrm", 93, "input.re:121"),
      ("css-6i1mj6", 94, "input.re:122"),
      ("css-1s5ovad", 95, "input.re:123"),
      ("css-1gpnijm", 96, "input.re:124"),
      ("css-7skajs", 97, "input.re:127"),
      ("css-1rk5c77", 98, "input.re:128"),
      ("css-10wvenl", 99, "input.re:129"),
      ("css-1pove5k", 100, "input.re:132"),
      ("css-rpmrwr", 101, "input.re:137"),
      ("css-ix8vqg", 102, "input.re:142"),
    ]
  ];
  
  CSS.make("css-10931kw", []);
  CSS.make("css-vb1oh5", []);
  
  CSS.make("css-p9wc4v", []);
  CSS.make("css-aycdjr", []);
  
  CSS.make("css-lkq5wc", []);
  CSS.make("css-1n1cxr5", []);
  CSS.make("css-wj71qr", []);
  
  module Color = {
    let text = CSS.hex("444");
    let background = CSS.hex("333");
  };
  let _backgroundString = Color.background |> CSS.Types.Color.toString;
  let colorTextString = Color.text |> CSS.Types.Color.toString;
  
  CSS.make("css-oyfsxg", []);
  CSS.make("css-ph83cf", []);
  CSS.make("css-1u1j8en", []);
  CSS.make(
    "css-cn94vr",
    [("--832a0d", CSS.Types.WebkitTextFillColor.toString(colorTextString))],
  );
  CSS.make("css-wpsqgr", []);
  CSS.make("css-1n25g6x", []);
  CSS.make("css-ab9kkl", []);
  
  let c = CSS.hex("e15a46");
  CSS.make("css-1uk3frv", [("--lbfuiv", CSS.Types.Color.toString(c))]);
  
  CSS.make("css-193xsn8", []);
  
  CSS.make("css-8u54kf", []);
  CSS.make("css-1937d8i", []);
  
  CSS.make("css-1sxpu00", []);
  CSS.make("css-hdf9kg", []);
  
  CSS.make("css-1femd40", []);
  CSS.make("css-jzawvk", []);
  CSS.make("css-1ogktew", []);
  CSS.make("css-121wv7d", []);
  CSS.make("css-19m31i0", []);
  CSS.make("css-wcap5s", []);
  CSS.make("css-fzlh9z", []);
  CSS.make("css-1tux3lk", []);
  CSS.make("css-d1k4m6", []);
  CSS.make("css-p9ivgn", []);
  CSS.make("css-pcqfts", []);
  CSS.make("css-1375p0m", []);
  CSS.make("css-6ikf52", []);
  CSS.make("css-umd9nc", []);
  CSS.make("css-nawhja", []);
  CSS.make("css-1ih6mwh", []);
  CSS.make("css-14t94kc", []);
  CSS.make("css-r9wwc6", [("--wowz0q", CSS.Types.Paint.toString(c))]);
  CSS.make("css-1e267vh", []);
  CSS.make("css-1m0fyio", []);
  CSS.make("css-vj8wqe", []);
  CSS.make("css-1ot0vnb", []);
  CSS.make("css-rdwtm2", []);
  CSS.make("css-o76glj", []);
  CSS.make("css-k0iv6e", []);
  CSS.make("css-1bq2sgy", []);
  CSS.make("css-w2okg6", []);
  CSS.make("css-1s4x2gg", []);
  CSS.make("css-9etxny", []);
  CSS.make("css-136q650", []);
  CSS.make("css-1uypsva", []);
  CSS.make("css-1eb34fw", []);
  let maskedImageUrl = `url("https://www.example.com/eye-uncrossed.svg");
  CSS.make(
    "css-14pdhid",
    [("--xp8xy9", CSS.Types.MaskImage.toString(maskedImageUrl))],
  );
  CSS.make("css-70s9bo", []);
  CSS.make("css-1gts0lu", []);
  CSS.make("css-ywqds1", []);
  CSS.make("css-1tpyopq", []);
  CSS.make("css-p9wc4v", []);
  CSS.make("css-1gvwe3j", []);
  CSS.make("css-1dgh5wz", []);
  CSS.make("css-1bbyivf", []);
  CSS.make("css-vb1oh5", []);
  CSS.make("css-160rpop", []);
  CSS.make(
    "css-1v9riyr",
    [("--1gp38du", CSS.Types.Paint.toString(Color.text))],
  );
  CSS.make("css-1fsw8y5", []);
  CSS.make("css-vikkth", []);
  CSS.make("css-1ch0aka", []);
  CSS.make("css-7qz130", []);
  CSS.make("css-1eg12h", []);
  CSS.make("css-1sqm1p7", []);
  CSS.make("css-6xita2", []);
  CSS.make("css-1to3bdm", []);
  CSS.make("css-1whn6oh", []);
  CSS.make("css-1085y9f", []);
  CSS.make("css-kwhfmf", []);
  CSS.make("css-10duwro", []);
  CSS.make("css-lpf7s2", []);
  
  CSS.make("css-phuui8", []);
  CSS.make("css-1ndort2", []);
  
  CSS.make("css-t0pmg1", []);
  CSS.make("css-e31k8y", []);
  
  CSS.make("css-1l49kwo", []);
  CSS.make("css-um578t", []);
  CSS.make("css-19yozsh", []);
  
  let lola = `hidden;
  CSS.make("css-1gfpkrm", [("--bf8y77", CSS.Types.Overflow.toString(lola))]);
  CSS.make("css-6i1mj6", []);
  CSS.make(
    "css-1s5ovad",
    [("--kwyrug", CSS.Types.OverflowY.toString(lola))],
  );
  CSS.make("css-1gpnijm", []);
  
  let value = `clip;
  CSS.make("css-7skajs", []);
  CSS.make(
    "css-1rk5c77",
    [("--18uccqm", CSS.Types.OverflowBlock.toString(value))],
  );
  CSS.make(
    "css-10wvenl",
    [("--1hnhy1", CSS.Types.OverflowInline.toString(value))],
  );
  
  CSS.make("css-1pove5k", []);
  
  CSS.make("css-rpmrwr", []);
  
  CSS.make("css-p9ivgn", []);
  
  let interpolation = `px(10);
  CSS.make(
    "css-ix8vqg",
    [
      ("--14m9hmq", CSS.Types.Right.toString(interpolation)),
      ("--1ks414u", CSS.Types.Bottom.toString(interpolation)),
    ],
  );

  $ dune build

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
  [@css "@keyframes keyframe-m6pt8e{0%{opacity:0;}100%{opacity:1;}}"];
  [@css ".css-19jubc4{-webkit-animation-name:random;animation-name:random;}"];
  [@css ".css-cmc89o{-webkit-animation-name:foo, bar;animation-name:foo, bar;}"];
  [@css
    ".css-1h4cubo{-webkit-animation-name:var(--o5g2e3);animation-name:var(--o5g2e3);}"
  ];
  [@css
    ".css-w478ox{-webkit-animation-name:var(--15epws3), var(--k2x469);animation-name:var(--15epws3), var(--k2x469);}"
  ];
  [@css ".css-1rug5cl{-webkit-animation-duration:0s;animation-duration:0s;}"];
  [@css ".css-10wms8v{-webkit-animation-duration:1s;animation-duration:1s;}"];
  [@css
    ".css-1ypza25{-webkit-animation-duration:100ms;animation-duration:100ms;}"
  ];
  [@css
    ".css-1c2xhbe{-webkit-animation-duration:1.64s, 15.22s;animation-duration:1.64s, 15.22s;}"
  ];
  [@css
    ".css-1wt5dew{-webkit-animation-duration:10s, 35s, 230ms;animation-duration:10s, 35s, 230ms;}"
  ];
  [@css
    ".css-1vaapuz{-webkit-animation-timing-function:ease;animation-timing-function:ease;}"
  ];
  [@css
    ".css-qu6i4s{-webkit-animation-timing-function:linear;animation-timing-function:linear;}"
  ];
  [@css
    ".css-1o0cqku{-webkit-animation-timing-function:ease-in;animation-timing-function:ease-in;}"
  ];
  [@css
    ".css-1h5n1sa{-webkit-animation-timing-function:ease-out;animation-timing-function:ease-out;}"
  ];
  [@css
    ".css-1d9g9dy{-webkit-animation-timing-function:ease-in-out;animation-timing-function:ease-in-out;}"
  ];
  [@css
    ".css-1rv3kar{-webkit-animation-timing-function:cubic-bezier(0.5, 0.5, 0.5, 0.5);animation-timing-function:cubic-bezier(0.5, 0.5, 0.5, 0.5);}"
  ];
  [@css
    ".css-1trgjmj{-webkit-animation-timing-function:cubic-bezier(0.5, 1.5, 0.5, -2.5);animation-timing-function:cubic-bezier(0.5, 1.5, 0.5, -2.5);}"
  ];
  [@css
    ".css-1detm0x{-webkit-animation-timing-function:step-start;animation-timing-function:step-start;}"
  ];
  [@css
    ".css-dg5sfz{-webkit-animation-timing-function:step-end;animation-timing-function:step-end;}"
  ];
  [@css
    ".css-1w5hiv2{-webkit-animation-timing-function:steps(3, start);animation-timing-function:steps(3, start);}"
  ];
  [@css
    ".css-1fiyr2s{-webkit-animation-timing-function:steps(5, end);animation-timing-function:steps(5, end);}"
  ];
  [@css
    ".css-1y236n2{-webkit-animation-timing-function:ease, step-start, cubic-bezier(0.1, 0.7, 1, 0.1);animation-timing-function:ease, step-start, cubic-bezier(0.1, 0.7, 1, 0.1);}"
  ];
  [@css
    ".css-h1tdvu{-webkit-animation-iteration-count:infinite;animation-iteration-count:infinite;}"
  ];
  [@css
    ".css-7pryp3{-webkit-animation-iteration-count:8;animation-iteration-count:8;}"
  ];
  [@css
    ".css-1x04hro{-webkit-animation-iteration-count:4.35;animation-iteration-count:4.35;}"
  ];
  [@css
    ".css-1yo4q98{-webkit-animation-iteration-count:2, 0, infinite;animation-iteration-count:2, 0, infinite;}"
  ];
  [@css
    ".css-1hck51i{-webkit-animation-direction:normal;animation-direction:normal;}"
  ];
  [@css
    ".css-gwcaup{-webkit-animation-direction:alternate;animation-direction:alternate;}"
  ];
  [@css
    ".css-q7gxy2{-webkit-animation-direction:reverse;animation-direction:reverse;}"
  ];
  [@css
    ".css-1dpv0c{-webkit-animation-direction:alternate-reverse;animation-direction:alternate-reverse;}"
  ];
  [@css
    ".css-18308ey{-webkit-animation-direction:normal, reverse;animation-direction:normal, reverse;}"
  ];
  [@css
    ".css-1nu7z0p{-webkit-animation-direction:alternate, reverse, normal;animation-direction:alternate, reverse, normal;}"
  ];
  [@css
    ".css-s1yfop{-webkit-animation-play-state:running;animation-play-state:running;}"
  ];
  [@css
    ".css-3f5luw{-webkit-animation-play-state:paused;animation-play-state:paused;}"
  ];
  [@css
    ".css-ma1lg3{-webkit-animation-play-state:paused, running, running;animation-play-state:paused, running, running;}"
  ];
  [@css ".css-d5dbwa{-webkit-animation-delay:1s;animation-delay:1s;}"];
  [@css ".css-16f6sf0{-webkit-animation-delay:-1s;animation-delay:-1s;}"];
  [@css
    ".css-1bdk71i{-webkit-animation-delay:2.1s, 480ms;animation-delay:2.1s, 480ms;}"
  ];
  [@css
    ".css-1jx7hed{-webkit-animation-fill-mode:none;animation-fill-mode:none;}"
  ];
  [@css
    ".css-184onc9{-webkit-animation-fill-mode:forwards;animation-fill-mode:forwards;}"
  ];
  [@css
    ".css-11rli5m{-webkit-animation-fill-mode:backwards;animation-fill-mode:backwards;}"
  ];
  [@css
    ".css-toihy7{-webkit-animation-fill-mode:both;animation-fill-mode:both;}"
  ];
  [@css
    ".css-126xhr7{-webkit-animation-fill-mode:both, forwards, none;animation-fill-mode:both, forwards, none;}"
  ];
  [@css
    ".css-1x8ce5g{-webkit-animation:foo 1s 2s infinite linear alternate both;animation:foo 1s 2s infinite linear alternate both;}"
  ];
  [@css
    ".css-1kc3seh{-webkit-animation:4s ease-in 1s infinite reverse both paused;animation:4s ease-in 1s infinite reverse both paused;}"
  ];
  [@css
    ".css-b4vy2u{-webkit-animation:a 300ms linear 400ms infinite reverse forwards running;animation:a 300ms linear 400ms infinite reverse forwards running;}"
  ];
  [@css
    "@keyframes keyframe-1n426j4{0%{height:var(--135wur0);}100%{height:var(--18ewl8i);}}"
  ];
  [@css
    ".css-1peq41y{-webkit-animation-name:var(--s3co8k);animation-name:var(--s3co8k);}"
  ];
  [@css
    ".css-12crld0{-webkit-animation:var(--1ibue14) 180ms ease-out 0s 1 normal both;animation:var(--1ibue14) 180ms ease-out 0s 1 normal both;}"
  ];
  [@css.classes
    [
      ("css-19jubc4", 1, "input.re:5"),
      ("css-cmc89o", 2, "input.re:6"),
      ("css-1h4cubo", 3, "input.re:7"),
      ("css-w478ox", 4, "input.re:8"),
      ("css-1rug5cl", 5, "input.re:9"),
      ("css-10wms8v", 6, "input.re:10"),
      ("css-1ypza25", 7, "input.re:11"),
      ("css-1c2xhbe", 8, "input.re:12"),
      ("css-1wt5dew", 9, "input.re:13"),
      ("css-1vaapuz", 10, "input.re:14"),
      ("css-qu6i4s", 11, "input.re:15"),
      ("css-1o0cqku", 12, "input.re:16"),
      ("css-1h5n1sa", 13, "input.re:17"),
      ("css-1d9g9dy", 14, "input.re:18"),
      ("css-1rv3kar", 15, "input.re:19"),
      ("css-1trgjmj", 16, "input.re:20"),
      ("css-1detm0x", 17, "input.re:21"),
      ("css-dg5sfz", 18, "input.re:22"),
      ("css-1w5hiv2", 19, "input.re:23"),
      ("css-1fiyr2s", 20, "input.re:24"),
      ("css-1y236n2", 21, "input.re:26"),
      ("css-h1tdvu", 22, "input.re:28"),
      ("css-7pryp3", 23, "input.re:29"),
      ("css-1x04hro", 24, "input.re:30"),
      ("css-1yo4q98", 25, "input.re:31"),
      ("css-1hck51i", 26, "input.re:32"),
      ("css-gwcaup", 27, "input.re:33"),
      ("css-q7gxy2", 28, "input.re:34"),
      ("css-1dpv0c", 29, "input.re:35"),
      ("css-18308ey", 30, "input.re:36"),
      ("css-1nu7z0p", 31, "input.re:37"),
      ("css-s1yfop", 32, "input.re:38"),
      ("css-3f5luw", 33, "input.re:39"),
      ("css-ma1lg3", 34, "input.re:40"),
      ("css-d5dbwa", 35, "input.re:41"),
      ("css-16f6sf0", 36, "input.re:42"),
      ("css-1bdk71i", 37, "input.re:43"),
      ("css-1jx7hed", 38, "input.re:44"),
      ("css-184onc9", 39, "input.re:45"),
      ("css-11rli5m", 40, "input.re:46"),
      ("css-toihy7", 41, "input.re:47"),
      ("css-126xhr7", 42, "input.re:48"),
      ("css-1x8ce5g", 43, "input.re:49"),
      ("css-1kc3seh", 44, "input.re:50"),
      ("css-b4vy2u", 45, "input.re:51"),
      ("css-1peq41y", 47, "input.re:66"),
      ("css-12crld0", 48, "input.re:67"),
    ]
  ];
  let foo = CSS.Types.AnimationName.make("keyframe-m6pt8e");
  let bar = CSS.Types.AnimationName.make("keyframe-m6pt8e");
  
  CSS.make("css-19jubc4", []);
  CSS.make("css-cmc89o", []);
  CSS.make(
    "css-1h4cubo",
    CSS.Types.AnimationName.toStyleVars("--o5g2e3", foo),
  );
  CSS.make(
    "css-w478ox",
    CSS.Types.AnimationName.toStyleVars("--15epws3", foo)
    @ CSS.Types.AnimationName.toStyleVars("--k2x469", bar),
  );
  CSS.make("css-1rug5cl", []);
  CSS.make("css-10wms8v", []);
  CSS.make("css-1ypza25", []);
  CSS.make("css-1c2xhbe", []);
  CSS.make("css-1wt5dew", []);
  CSS.make("css-1vaapuz", []);
  CSS.make("css-qu6i4s", []);
  CSS.make("css-1o0cqku", []);
  CSS.make("css-1h5n1sa", []);
  CSS.make("css-1d9g9dy", []);
  CSS.make("css-1rv3kar", []);
  CSS.make("css-1trgjmj", []);
  CSS.make("css-1detm0x", []);
  CSS.make("css-dg5sfz", []);
  CSS.make("css-1w5hiv2", []);
  CSS.make("css-1fiyr2s", []);
  CSS.make("css-1y236n2", []);
  CSS.make("css-h1tdvu", []);
  CSS.make("css-7pryp3", []);
  CSS.make("css-1x04hro", []);
  CSS.make("css-1yo4q98", []);
  CSS.make("css-1hck51i", []);
  CSS.make("css-gwcaup", []);
  CSS.make("css-q7gxy2", []);
  CSS.make("css-1dpv0c", []);
  CSS.make("css-18308ey", []);
  CSS.make("css-1nu7z0p", []);
  CSS.make("css-s1yfop", []);
  CSS.make("css-3f5luw", []);
  CSS.make("css-ma1lg3", []);
  CSS.make("css-d5dbwa", []);
  CSS.make("css-16f6sf0", []);
  CSS.make("css-1bdk71i", []);
  CSS.make("css-1jx7hed", []);
  CSS.make("css-184onc9", []);
  CSS.make("css-11rli5m", []);
  CSS.make("css-toihy7", []);
  CSS.make("css-126xhr7", []);
  CSS.make("css-1x8ce5g", []);
  CSS.make("css-1kc3seh", []);
  CSS.make("css-b4vy2u", []);
  
  let previousHeight = 20;
  let currentHeight = 80;
  let previous = `px(previousHeight);
  let current = `px(currentHeight);
  let resize =
    CSS.Types.AnimationName.make(
      ~vars=[
        ("--135wur0", CSS.Types.Height.toString(previous)),
        ("--18ewl8i", CSS.Types.Height.toString(current)),
      ],
      "keyframe-1n426j4",
    );
  
  CSS.make(
    "css-1peq41y",
    CSS.Types.AnimationName.toStyleVars("--s3co8k", resize),
  );
  CSS.make(
    "css-12crld0",
    CSS.Types.AnimationName.toStyleVars("--1ibue14", resize),
  );

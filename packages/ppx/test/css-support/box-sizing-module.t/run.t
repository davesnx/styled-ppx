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
  [@css
    ".css-1ndort2{width:-webkit-max-content;width:-moz-max-content;width:max-content;}"
  ];
  [@css
    ".css-1lb5jva{width:-webkit-min-content;width:-moz-min-content;width:min-content;}"
  ];
  [@css ".css-11lrj3q{width:fit-content(10%);}"];
  [@css
    ".css-75n7w4{min-width:-webkit-max-content;min-width:-moz-max-content;min-width:max-content;}"
  ];
  [@css
    ".css-spz1yd{min-width:-webkit-min-content;min-width:-moz-min-content;min-width:min-content;}"
  ];
  [@css ".css-1lqac35{min-width:fit-content(10%);}"];
  [@css
    ".css-ywqds1{max-width:-webkit-max-content;max-width:-moz-max-content;max-width:max-content;}"
  ];
  [@css
    ".css-bp4oey{max-width:-webkit-min-content;max-width:-moz-min-content;max-width:min-content;}"
  ];
  [@css ".css-1xs25ko{max-width:fit-content(10%);}"];
  [@css
    ".css-1m6pg2h{height:-webkit-max-content;height:-moz-max-content;height:max-content;}"
  ];
  [@css
    ".css-7j1oky{height:-webkit-min-content;height:-moz-min-content;height:min-content;}"
  ];
  [@css ".css-o2bo1l{height:fit-content(10%);}"];
  [@css
    ".css-1qf3w16{min-height:-webkit-max-content;min-height:-moz-max-content;min-height:max-content;}"
  ];
  [@css
    ".css-18nwhim{min-height:-webkit-min-content;min-height:-moz-min-content;min-height:min-content;}"
  ];
  [@css ".css-7tw01x{min-height:fit-content(10%);}"];
  [@css
    ".css-8851up{max-height:-webkit-max-content;max-height:-moz-max-content;max-height:max-content;}"
  ];
  [@css
    ".css-eutefs{max-height:-webkit-min-content;max-height:-moz-min-content;max-height:min-content;}"
  ];
  [@css ".css-cxr2mn{max-height:fit-content(10%);}"];
  [@css ".css-j044o3{aspect-ratio:auto;}"];
  [@css ".css-1t4setr{aspect-ratio:2;}"];
  [@css ".css-rpmrwr{aspect-ratio:16 / 9;}"];
  [@css
    ".css-phuui8{width:-webkit-fit-content;width:-moz-fit-content;width:fit-content;}"
  ];
  [@css
    ".css-pril7g{min-width:-webkit-fit-content;min-width:-moz-fit-content;min-width:fit-content;}"
  ];
  [@css
    ".css-6vks67{max-width:-webkit-fit-content;max-width:-moz-fit-content;max-width:fit-content;}"
  ];
  [@css
    ".css-9etxny{height:-webkit-fit-content;height:-moz-fit-content;height:fit-content;}"
  ];
  [@css
    ".css-13jjhlw{min-height:-webkit-fit-content;min-height:-moz-fit-content;min-height:fit-content;}"
  ];
  [@css
    ".css-1xe1fay{max-height:-webkit-fit-content;max-height:-moz-fit-content;max-height:fit-content;}"
  ];
  [@css.classes
    [
      ("css-1ndort2", 0, "input.re:2"),
      ("css-1lb5jva", 1, "input.re:3"),
      ("css-11lrj3q", 2, "input.re:4"),
      ("css-75n7w4", 3, "input.re:5"),
      ("css-spz1yd", 4, "input.re:6"),
      ("css-1lqac35", 5, "input.re:7"),
      ("css-ywqds1", 6, "input.re:8"),
      ("css-bp4oey", 7, "input.re:9"),
      ("css-1xs25ko", 8, "input.re:10"),
      ("css-1m6pg2h", 9, "input.re:11"),
      ("css-7j1oky", 10, "input.re:12"),
      ("css-o2bo1l", 11, "input.re:13"),
      ("css-1qf3w16", 12, "input.re:14"),
      ("css-18nwhim", 13, "input.re:15"),
      ("css-7tw01x", 14, "input.re:16"),
      ("css-8851up", 15, "input.re:17"),
      ("css-eutefs", 16, "input.re:18"),
      ("css-cxr2mn", 17, "input.re:19"),
      ("css-j044o3", 18, "input.re:25"),
      ("css-1t4setr", 19, "input.re:26"),
      ("css-rpmrwr", 20, "input.re:27"),
      ("css-phuui8", 21, "input.re:41"),
      ("css-pril7g", 22, "input.re:44"),
      ("css-6vks67", 23, "input.re:47"),
      ("css-9etxny", 24, "input.re:50"),
      ("css-13jjhlw", 25, "input.re:53"),
      ("css-1xe1fay", 26, "input.re:56"),
    ]
  ];
  
  CSS.make("css-1ndort2", []);
  CSS.make("css-1lb5jva", []);
  CSS.make("css-11lrj3q", []);
  CSS.make("css-75n7w4", []);
  CSS.make("css-spz1yd", []);
  CSS.make("css-1lqac35", []);
  CSS.make("css-ywqds1", []);
  CSS.make("css-bp4oey", []);
  CSS.make("css-1xs25ko", []);
  CSS.make("css-1m6pg2h", []);
  CSS.make("css-7j1oky", []);
  CSS.make("css-o2bo1l", []);
  CSS.make("css-1qf3w16", []);
  CSS.make("css-18nwhim", []);
  CSS.make("css-7tw01x", []);
  CSS.make("css-8851up", []);
  CSS.make("css-eutefs", []);
  CSS.make("css-cxr2mn", []);
  
  CSS.make("css-j044o3", []);
  CSS.make("css-1t4setr", []);
  CSS.make("css-rpmrwr", []);
  
  CSS.make("css-phuui8", []);
  
  CSS.make("css-pril7g", []);
  
  CSS.make("css-6vks67", []);
  
  CSS.make("css-9etxny", []);
  
  CSS.make("css-13jjhlw", []);
  
  CSS.make("css-1xe1fay", []);

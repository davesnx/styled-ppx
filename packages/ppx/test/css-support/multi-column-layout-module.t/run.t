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
  [@css ".css-13k7wqw{-webkit-column-width:10em;column-width:10em;}"];
  [@css ".css-1375p0m{-webkit-column-width:auto;column-width:auto;}"];
  [@css ".css-19le4e4{-webkit-column-count:2;column-count:2;}"];
  [@css ".css-1k8ke27{-webkit-column-count:auto;column-count:auto;}"];
  [@css ".css-2nj7lp{-webkit-columns:100px;columns:100px;}"];
  [@css ".css-1cw3a39{-webkit-columns:3;columns:3;}"];
  [@css ".css-snhhwh{-webkit-columns:10em 2;columns:10em 2;}"];
  [@css ".css-uuqyiw{-webkit-columns:auto auto;columns:auto auto;}"];
  [@css ".css-4vnoyf{-webkit-columns:2 10em;columns:2 10em;}"];
  [@css ".css-1szp22b{-webkit-columns:auto 10em;columns:auto 10em;}"];
  [@css ".css-1g71fvk{-webkit-columns:2 auto;columns:2 auto;}"];
  [@css ".css-y5euw3{-webkit-column-rule-color:red;column-rule-color:red;}"];
  [@css ".css-a4fmd5{-webkit-column-rule-style:none;column-rule-style:none;}"];
  [@css
    ".css-12s9hy7{-webkit-column-rule-style:solid;column-rule-style:solid;}"
  ];
  [@css
    ".css-1n8ajtl{-webkit-column-rule-style:dotted;column-rule-style:dotted;}"
  ];
  [@css ".css-1dgxhp9{-webkit-column-rule-width:1px;column-rule-width:1px;}"];
  [@css
    ".css-1epu1pl{-webkit-column-rule:transparent;column-rule:transparent;}"
  ];
  [@css
    ".css-1ra21bw{-webkit-column-rule:1px solid black;column-rule:1px solid black;}"
  ];
  [@css ".css-18qq0dh{-webkit-column-span:none;column-span:none;}"];
  [@css ".css-1ys26ee{-webkit-column-span:all;column-span:all;}"];
  [@css ".css-v6ez40{-webkit-column-fill:auto;column-fill:auto;}"];
  [@css ".css-15pbv1g{-webkit-column-fill:balance;column-fill:balance;}"];
  [@css
    ".css-1xytl8c{-webkit-column-fill:balance-all;column-fill:balance-all;}"
  ];
  [@css.classes
    [
      ("css-13k7wqw", 0, "input.re:2"),
      ("css-1375p0m", 1, "input.re:3"),
      ("css-19le4e4", 2, "input.re:4"),
      ("css-1k8ke27", 3, "input.re:5"),
      ("css-2nj7lp", 4, "input.re:6"),
      ("css-1cw3a39", 5, "input.re:7"),
      ("css-snhhwh", 6, "input.re:8"),
      ("css-uuqyiw", 7, "input.re:11"),
      ("css-4vnoyf", 8, "input.re:12"),
      ("css-1szp22b", 9, "input.re:13"),
      ("css-1g71fvk", 10, "input.re:14"),
      ("css-y5euw3", 11, "input.re:15"),
      ("css-a4fmd5", 12, "input.re:16"),
      ("css-12s9hy7", 13, "input.re:17"),
      ("css-1n8ajtl", 14, "input.re:18"),
      ("css-1dgxhp9", 15, "input.re:19"),
      ("css-1epu1pl", 16, "input.re:20"),
      ("css-1ra21bw", 17, "input.re:21"),
      ("css-18qq0dh", 18, "input.re:22"),
      ("css-1ys26ee", 19, "input.re:23"),
      ("css-v6ez40", 20, "input.re:24"),
      ("css-15pbv1g", 21, "input.re:25"),
      ("css-1xytl8c", 22, "input.re:26"),
    ]
  ];
  
  CSS.make("css-13k7wqw", []);
  CSS.make("css-1375p0m", []);
  CSS.make("css-19le4e4", []);
  CSS.make("css-1k8ke27", []);
  CSS.make("css-2nj7lp", []);
  CSS.make("css-1cw3a39", []);
  CSS.make("css-snhhwh", []);
  
  CSS.make("css-uuqyiw", []);
  CSS.make("css-4vnoyf", []);
  CSS.make("css-1szp22b", []);
  CSS.make("css-1g71fvk", []);
  CSS.make("css-y5euw3", []);
  CSS.make("css-a4fmd5", []);
  CSS.make("css-12s9hy7", []);
  CSS.make("css-1n8ajtl", []);
  CSS.make("css-1dgxhp9", []);
  CSS.make("css-1epu1pl", []);
  CSS.make("css-1ra21bw", []);
  CSS.make("css-18qq0dh", []);
  CSS.make("css-1ys26ee", []);
  CSS.make("css-v6ez40", []);
  CSS.make("css-15pbv1g", []);
  CSS.make("css-1xytl8c", []);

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
  [@css ".css-11erqyk{mix-blend-mode:normal;}"];
  [@css ".css-137up2p{mix-blend-mode:multiply;}"];
  [@css ".css-1vid6v6{mix-blend-mode:screen;}"];
  [@css ".css-1xljrcz{mix-blend-mode:overlay;}"];
  [@css ".css-c6dr91{mix-blend-mode:darken;}"];
  [@css ".css-17em912{mix-blend-mode:lighten;}"];
  [@css ".css-4krke9{mix-blend-mode:color-dodge;}"];
  [@css ".css-17ihe06{mix-blend-mode:color-burn;}"];
  [@css ".css-17modsm{mix-blend-mode:hard-light;}"];
  [@css ".css-92ac3l{mix-blend-mode:soft-light;}"];
  [@css ".css-zn0o1x{mix-blend-mode:difference;}"];
  [@css ".css-ig4jog{mix-blend-mode:exclusion;}"];
  [@css ".css-17nh8e6{mix-blend-mode:hue;}"];
  [@css ".css-bo931p{mix-blend-mode:saturation;}"];
  [@css ".css-12s49g2{mix-blend-mode:color;}"];
  [@css ".css-1fw6jlo{mix-blend-mode:luminosity;}"];
  [@css ".css-e53dc3{isolation:auto;}"];
  [@css ".css-s1g48x{isolation:isolate;}"];
  [@css ".css-r5xbi1{background-blend-mode:normal;}"];
  [@css ".css-17qlp47{background-blend-mode:multiply;}"];
  [@css ".css-vjrz97{background-blend-mode:screen;}"];
  [@css ".css-1w7szie{background-blend-mode:overlay;}"];
  [@css ".css-190x767{background-blend-mode:darken;}"];
  [@css ".css-1dzoino{background-blend-mode:lighten;}"];
  [@css ".css-xyv00x{background-blend-mode:color-dodge;}"];
  [@css ".css-kfrjwz{background-blend-mode:color-burn;}"];
  [@css ".css-d9wy4j{background-blend-mode:hard-light;}"];
  [@css ".css-10dvb9r{background-blend-mode:soft-light;}"];
  [@css ".css-1tj95hh{background-blend-mode:difference;}"];
  [@css ".css-nxr1d0{background-blend-mode:exclusion;}"];
  [@css ".css-lqamaq{background-blend-mode:hue;}"];
  [@css ".css-t3kkj8{background-blend-mode:saturation;}"];
  [@css ".css-1ixryeb{background-blend-mode:color;}"];
  [@css ".css-12e6jgp{background-blend-mode:luminosity;}"];
  [@css ".css-uz54ww{background-blend-mode:normal, multiply;}"];
  [@css.classes
    [
      ("css-11erqyk", 0, "input.re:2"),
      ("css-137up2p", 1, "input.re:3"),
      ("css-1vid6v6", 2, "input.re:4"),
      ("css-1xljrcz", 3, "input.re:5"),
      ("css-c6dr91", 4, "input.re:6"),
      ("css-17em912", 5, "input.re:7"),
      ("css-4krke9", 6, "input.re:8"),
      ("css-17ihe06", 7, "input.re:9"),
      ("css-17modsm", 8, "input.re:10"),
      ("css-92ac3l", 9, "input.re:11"),
      ("css-zn0o1x", 10, "input.re:12"),
      ("css-ig4jog", 11, "input.re:13"),
      ("css-17nh8e6", 12, "input.re:14"),
      ("css-bo931p", 13, "input.re:15"),
      ("css-12s49g2", 14, "input.re:16"),
      ("css-1fw6jlo", 15, "input.re:17"),
      ("css-e53dc3", 16, "input.re:18"),
      ("css-s1g48x", 17, "input.re:19"),
      ("css-r5xbi1", 18, "input.re:20"),
      ("css-17qlp47", 19, "input.re:21"),
      ("css-vjrz97", 20, "input.re:22"),
      ("css-1w7szie", 21, "input.re:23"),
      ("css-190x767", 22, "input.re:24"),
      ("css-1dzoino", 23, "input.re:25"),
      ("css-xyv00x", 24, "input.re:26"),
      ("css-kfrjwz", 25, "input.re:27"),
      ("css-d9wy4j", 26, "input.re:28"),
      ("css-10dvb9r", 27, "input.re:29"),
      ("css-1tj95hh", 28, "input.re:30"),
      ("css-nxr1d0", 29, "input.re:31"),
      ("css-lqamaq", 30, "input.re:32"),
      ("css-t3kkj8", 31, "input.re:33"),
      ("css-1ixryeb", 32, "input.re:34"),
      ("css-12e6jgp", 33, "input.re:35"),
      ("css-uz54ww", 34, "input.re:36"),
    ]
  ];
  
  CSS.make("css-11erqyk", []);
  CSS.make("css-137up2p", []);
  CSS.make("css-1vid6v6", []);
  CSS.make("css-1xljrcz", []);
  CSS.make("css-c6dr91", []);
  CSS.make("css-17em912", []);
  CSS.make("css-4krke9", []);
  CSS.make("css-17ihe06", []);
  CSS.make("css-17modsm", []);
  CSS.make("css-92ac3l", []);
  CSS.make("css-zn0o1x", []);
  CSS.make("css-ig4jog", []);
  CSS.make("css-17nh8e6", []);
  CSS.make("css-bo931p", []);
  CSS.make("css-12s49g2", []);
  CSS.make("css-1fw6jlo", []);
  CSS.make("css-e53dc3", []);
  CSS.make("css-s1g48x", []);
  CSS.make("css-r5xbi1", []);
  CSS.make("css-17qlp47", []);
  CSS.make("css-vjrz97", []);
  CSS.make("css-1w7szie", []);
  CSS.make("css-190x767", []);
  CSS.make("css-1dzoino", []);
  CSS.make("css-xyv00x", []);
  CSS.make("css-kfrjwz", []);
  CSS.make("css-d9wy4j", []);
  CSS.make("css-10dvb9r", []);
  CSS.make("css-1tj95hh", []);
  CSS.make("css-nxr1d0", []);
  CSS.make("css-lqamaq", []);
  CSS.make("css-t3kkj8", []);
  CSS.make("css-1ixryeb", []);
  CSS.make("css-12e6jgp", []);
  CSS.make("css-uz54ww", []);

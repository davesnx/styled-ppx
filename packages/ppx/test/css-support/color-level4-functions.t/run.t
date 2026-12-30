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
  [@css ".css-yt1krq{color:hwb(0 0% 0%);}"];
  [@css ".css-1u70r7z{color:hwb(0 0% 0% / 0.5);}"];
  [@css ".css-mrr4nr{color:hwb(120 30% 50%);}"];
  [@css ".css-hjzqvr{color:hwb(120 30% 50% / 0.8);}"];
  [@css ".css-16o3sac{color:lab(0% 0 0);}"];
  [@css ".css-iqhe1c{color:lab(0% 0 0 / 0.5);}"];
  [@css ".css-pmi1uw{color:lab(50% 20 -30);}"];
  [@css ".css-1gp9llx{color:lab(50% 20 -30 / 0.8);}"];
  [@css ".css-bsxkg1{color:lch(0% 0 0);}"];
  [@css ".css-1u3u4hd{color:lch(0% 0 0 / 0.5);}"];
  [@css ".css-1jav32s{color:lch(50% 30 120);}"];
  [@css ".css-9eu1ni{color:lch(50% 30 120 / 0.8);}"];
  [@css ".css-jzwh2g{color:oklab(0% 0 0);}"];
  [@css ".css-1t77n8u{color:oklab(0% 0 0 / 0.5);}"];
  [@css ".css-1m6apsf{color:oklab(50% 0.1 -0.1);}"];
  [@css ".css-i0i8uw{color:oklab(50% 0.1 -0.1 / 0.8);}"];
  [@css ".css-y5w26v{color:oklch(0% 0 0);}"];
  [@css ".css-1ry9gic{color:oklch(0% 0 0 / 0.5);}"];
  [@css ".css-12wc7i2{color:oklch(50% 0.15 120);}"];
  [@css ".css-akohrb{color:oklch(50% 0.15 120 / 0.8);}"];
  [@css ".css-to4k93{color:light-dark(white, black);}"];
  [@css ".css-1tayvbu{color:light-dark(#fff, #000);}"];
  [@css ".css-bkpd0x{color:light-dark(rgb(255, 255, 255), rgb(0, 0, 0));}"];
  [@css ".css-btrjmx{background-color:light-dark(#f0f0f0, #1a1a1a);}"];
  [@css ".css-sgsaq0{color:color(srgb 1 0.5 0);}"];
  [@css ".css-1d3a1hx{color:color(srgb 1 0.5 0 / 0.5);}"];
  [@css ".css-1mkpmvt{color:color(display-p3 1 0.5 0);}"];
  [@css ".css-10xu0fs{color:color(display-p3 1 0.5 0 / 0.5);}"];
  [@css ".css-11hkqzy{background-color:hwb(0 0% 0%);}"];
  [@css ".css-7j3r68{background-color:lab(50% 20 -30);}"];
  [@css ".css-14anwmz{background-color:lch(50% 30 120);}"];
  [@css ".css-ze8v4u{background-color:oklab(50% 0.1 -0.1);}"];
  [@css ".css-yc6oc0{background-color:oklch(50% 0.15 120);}"];
  [@css.classes
    [
      ("css-yt1krq", 0, "input.re:4"),
      ("css-1u70r7z", 1, "input.re:5"),
      ("css-mrr4nr", 2, "input.re:6"),
      ("css-hjzqvr", 3, "input.re:7"),
      ("css-16o3sac", 4, "input.re:10"),
      ("css-iqhe1c", 5, "input.re:11"),
      ("css-pmi1uw", 6, "input.re:12"),
      ("css-1gp9llx", 7, "input.re:13"),
      ("css-bsxkg1", 8, "input.re:16"),
      ("css-1u3u4hd", 9, "input.re:17"),
      ("css-1jav32s", 10, "input.re:18"),
      ("css-9eu1ni", 11, "input.re:19"),
      ("css-jzwh2g", 12, "input.re:22"),
      ("css-1t77n8u", 13, "input.re:23"),
      ("css-1m6apsf", 14, "input.re:24"),
      ("css-i0i8uw", 15, "input.re:25"),
      ("css-y5w26v", 16, "input.re:28"),
      ("css-1ry9gic", 17, "input.re:29"),
      ("css-12wc7i2", 18, "input.re:30"),
      ("css-akohrb", 19, "input.re:31"),
      ("css-to4k93", 20, "input.re:34"),
      ("css-1tayvbu", 21, "input.re:35"),
      ("css-bkpd0x", 22, "input.re:36"),
      ("css-btrjmx", 23, "input.re:37"),
      ("css-sgsaq0", 24, "input.re:40"),
      ("css-1d3a1hx", 25, "input.re:41"),
      ("css-1mkpmvt", 26, "input.re:42"),
      ("css-10xu0fs", 27, "input.re:43"),
      ("css-11hkqzy", 28, "input.re:46"),
      ("css-7j3r68", 29, "input.re:47"),
      ("css-14anwmz", 30, "input.re:48"),
      ("css-ze8v4u", 31, "input.re:49"),
      ("css-yc6oc0", 32, "input.re:50"),
    ]
  ];
  
  CSS.make("css-yt1krq", []);
  CSS.make("css-1u70r7z", []);
  CSS.make("css-mrr4nr", []);
  CSS.make("css-hjzqvr", []);
  
  CSS.make("css-16o3sac", []);
  CSS.make("css-iqhe1c", []);
  CSS.make("css-pmi1uw", []);
  CSS.make("css-1gp9llx", []);
  
  CSS.make("css-bsxkg1", []);
  CSS.make("css-1u3u4hd", []);
  CSS.make("css-1jav32s", []);
  CSS.make("css-9eu1ni", []);
  
  CSS.make("css-jzwh2g", []);
  CSS.make("css-1t77n8u", []);
  CSS.make("css-1m6apsf", []);
  CSS.make("css-i0i8uw", []);
  
  CSS.make("css-y5w26v", []);
  CSS.make("css-1ry9gic", []);
  CSS.make("css-12wc7i2", []);
  CSS.make("css-akohrb", []);
  
  CSS.make("css-to4k93", []);
  CSS.make("css-1tayvbu", []);
  CSS.make("css-bkpd0x", []);
  CSS.make("css-btrjmx", []);
  
  CSS.make("css-sgsaq0", []);
  CSS.make("css-1d3a1hx", []);
  CSS.make("css-1mkpmvt", []);
  CSS.make("css-10xu0fs", []);
  
  CSS.make("css-11hkqzy", []);
  CSS.make("css-7j3r68", []);
  CSS.make("css-14anwmz", []);
  CSS.make("css-ze8v4u", []);
  CSS.make("css-yc6oc0", []);

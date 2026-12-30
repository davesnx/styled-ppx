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
  [@css "@property --1k5nkqd{syntax:\"*\";inherits:false;}"];
  [@css "@property --5hjr5g{syntax:\"*\";inherits:false;}"];
  [@css "@property --10mjkou{syntax:\"*\";inherits:false;}"];
  [@css "@property --14ygdww{syntax:\"*\";inherits:false;}"];
  [@css "@property --12cyna9{syntax:\"*\";inherits:false;}"];
  [@css "@property --1x2gp5k{syntax:\"*\";inherits:false;}"];
  [@css "@property --1khtlpk{syntax:\"*\";inherits:false;}"];
  [@css "@property --1ezk5l2{syntax:\"*\";inherits:false;}"];
  [@css "@property --1s6yp34{syntax:\"*\";inherits:false;}"];
  [@css "@property --x9o0rp{syntax:\"*\";inherits:false;}"];
  [@css "@property --fz6edc{syntax:\"*\";inherits:false;}"];
  [@css "@property --pmgqix{syntax:\"*\";inherits:false;}"];
  [@css "@property --1r4ih55{syntax:\"*\";inherits:false;}"];
  [@css "@property --18wd64n{syntax:\"*\";inherits:false;}"];
  [@css "@property --zj4ay3{syntax:\"*\";inherits:false;}"];
  [@css "@property --1vzjt6z{syntax:\"*\";inherits:false;}"];
  [@css "@property --1pxcgve{syntax:\"*\";inherits:false;}"];
  [@css "@property --k7e8e8{syntax:\"*\";inherits:false;}"];
  [@css "@property --1fdd4v9{syntax:\"*\";inherits:false;}"];
  [@css "@property --zcyyh0{syntax:\"*\";inherits:false;}"];
  [@css "@property --12p6ipc{syntax:\"*\";inherits:false;}"];
  [@css "@property --qfxuca{syntax:\"*\";inherits:false;}"];
  [@css "@property --15543cw{syntax:\"*\";inherits:false;}"];
  [@css "@property --1fc86n3{syntax:\"*\";inherits:false;}"];
  [@css "@property --g06xju{syntax:\"*\";inherits:false;}"];
  [@css "@property --j6qcsa{syntax:\"*\";inherits:false;}"];
  [@css "@property --1tos5uo{syntax:\"*\";inherits:false;}"];
  [@css "@property --175ktpi{syntax:\"*\";inherits:false;}"];
  [@css "@property --1nkke1s{syntax:\"*\";inherits:false;}"];
  [@css "@property --1vwwkv0{syntax:\"*\";inherits:false;}"];
  [@css "@property --13dsuph{syntax:\"*\";inherits:false;}"];
  [@css "@property --xb2yhd{syntax:\"*\";inherits:false;}"];
  [@css "@property --19hpf4z{syntax:\"*\";inherits:false;}"];
  [@css "@property --17pfo6z{syntax:\"*\";inherits:false;}"];
  [@css ".css-1l6si8l{transition-property:none;}"];
  [@css ".css-1kettqy{transition-property:all;}"];
  [@css ".css-16ir9wl{transition-property:width;}"];
  [@css ".css-u1efrk{transition-property:width, height;}"];
  [@css ".css-ovzn6e{transition-duration:0s;}"];
  [@css ".css-1ptcpp5{transition-duration:1s;}"];
  [@css ".css-1xguq4g{transition-duration:100ms;}"];
  [@css ".css-vesbv4{transition-duration:10s, 30s, 230ms;}"];
  [@css ".css-pqg0vc{transition-timing-function:ease;}"];
  [@css ".css-x3cs8n{transition-timing-function:linear;}"];
  [@css ".css-r789ap{transition-timing-function:ease-in;}"];
  [@css ".css-fblnoh{transition-timing-function:ease-out;}"];
  [@css ".css-ex0r5q{transition-timing-function:ease-in-out;}"];
  [@css
    ".css-te2593{transition-timing-function:cubic-bezier(0.5, 0.5, 0.5, 0.5);}"
  ];
  [@css
    ".css-1dbe2vg{transition-timing-function:cubic-bezier(0.5, 1.5, 0.5, -2.5);}"
  ];
  [@css ".css-1hkv6ob{transition-timing-function:step-start;}"];
  [@css ".css-jqemen{transition-timing-function:step-end;}"];
  [@css ".css-uwdxm3{transition-timing-function:steps(3, start);}"];
  [@css ".css-1cg8hoq{transition-timing-function:steps(5, end);}"];
  [@css
    ".css-1fap94b{transition-timing-function:ease, step-start, cubic-bezier(0.1, 0.7, 1, 0.1);}"
  ];
  [@css ".css-1g14djn{transition-delay:1s;}"];
  [@css ".css-1elmmi3{transition-delay:-1s;}"];
  [@css ".css-q6907j{transition-delay:2s, 4ms;}"];
  [@css ".css-5lm79a{transition-behavior:normal;}"];
  [@css ".css-1h2nssu{transition-behavior:allow-discrete;}"];
  [@css ".css-1xl3d25{transition-behavior:allow-discrete, normal;}"];
  [@css ".css-fxt6jp{transition:margin-right 2s, opacity 0.5s;}"];
  [@css ".css-14fj5nz{transition:1s 2s width linear;}"];
  [@css ".css-12kvy9a{transition:none;}"];
  [@css ".css-puzlvo{transition:margin-right;}"];
  [@css ".css-1c2axhb{transition:margin-right ease-in;}"];
  [@css ".css-30rcuc{transition:0.5s;}"];
  [@css ".css-4whznp{transition:200ms 0.5s;}"];
  [@css ".css-194161v{transition:linear;}"];
  [@css ".css-1lxiw91{transition:1s 0.5s linear margin-right;}"];
  [@css ".css-1ku91p0{transition:display 4s allow-discrete;}"];
  [@css ".css-1mtj2oi{transition:all 0.5s ease-out allow-discrete;}"];
  [@css ".css-7ojpzy{transition:var(--1k5nkqd);}"];
  [@css ".css-a548s{transition:var(--5hjr5g);}"];
  [@css
    ".css-oenqum{transition:var(--10mjkou) var(--14ygdww) var(--12cyna9) var(--1x2gp5k) var(--1khtlpk);}"
  ];
  [@css
    ".css-x5g54m{transition:var(--1ezk5l2) var(--1s6yp34) var(--x9o0rp) var(--fz6edc), var(--pmgqix) 0s;}"
  ];
  [@css ".css-c4ejjw{transition:var(--1r4ih55) 0.2s ease-out 3s;}"];
  [@css ".css-qu4qej{transition:var(--18wd64n) 0.2s var(--zj4ay3) 3s;}"];
  [@css
    ".css-6s8jn9{transition:var(--1vzjt6z) var(--1pxcgve) var(--k7e8e8) 3s;}"
  ];
  [@css
    ".css-vcrx16{transition:margin-right var(--1fdd4v9) ease-out var(--zcyyh0);}"
  ];
  [@css
    ".css-pr3v8h{transition:var(--12p6ipc) var(--qfxuca) ease-out var(--15543cw);}"
  ];
  [@css ".css-1565bv4{transition:margin-right 0.2s var(--1fc86n3) 3s;}"];
  [@css ".css-x8ag94{transition:margin-right 0.2s ease-out var(--g06xju);}"];
  [@css ".css-50q4g6{transition:var(--j6qcsa) 0.2s ease-in;}"];
  [@css ".css-12adh8y{transition:var(--1tos5uo) 0.2s var(--175ktpi);}"];
  [@css ".css-1dr21kh{transition:margin-right var(--1nkke1s) ease-in;}"];
  [@css ".css-3bsrz2{transition:var(--1vwwkv0) var(--13dsuph) ease-in;}"];
  [@css ".css-93d0r7{transition:margin-right 0.2s var(--xb2yhd);}"];
  [@css ".css-njht1l{transition:var(--19hpf4z) 0.2s;}"];
  [@css ".css-1tim1xj{transition:margin-right var(--17pfo6z);}"];
  [@css.classes
    [
      ("css-1l6si8l", 34, "input.re:2"),
      ("css-1kettqy", 35, "input.re:3"),
      ("css-16ir9wl", 36, "input.re:4"),
      ("css-u1efrk", 37, "input.re:5"),
      ("css-ovzn6e", 38, "input.re:6"),
      ("css-1ptcpp5", 39, "input.re:7"),
      ("css-1xguq4g", 40, "input.re:8"),
      ("css-vesbv4", 41, "input.re:9"),
      ("css-pqg0vc", 42, "input.re:10"),
      ("css-x3cs8n", 43, "input.re:11"),
      ("css-r789ap", 44, "input.re:12"),
      ("css-fblnoh", 45, "input.re:13"),
      ("css-ex0r5q", 46, "input.re:14"),
      ("css-te2593", 47, "input.re:15"),
      ("css-1dbe2vg", 48, "input.re:16"),
      ("css-1hkv6ob", 49, "input.re:17"),
      ("css-jqemen", 50, "input.re:18"),
      ("css-uwdxm3", 51, "input.re:19"),
      ("css-1cg8hoq", 52, "input.re:20"),
      ("css-1fap94b", 53, "input.re:22"),
      ("css-1g14djn", 54, "input.re:24"),
      ("css-1elmmi3", 55, "input.re:25"),
      ("css-q6907j", 56, "input.re:26"),
      ("css-5lm79a", 57, "input.re:27"),
      ("css-1h2nssu", 58, "input.re:28"),
      ("css-1xl3d25", 59, "input.re:29"),
      ("css-fxt6jp", 60, "input.re:30"),
      ("css-14fj5nz", 61, "input.re:31"),
      ("css-12kvy9a", 62, "input.re:32"),
      ("css-puzlvo", 63, "input.re:33"),
      ("css-1c2axhb", 64, "input.re:34"),
      ("css-30rcuc", 65, "input.re:35"),
      ("css-4whznp", 66, "input.re:36"),
      ("css-194161v", 67, "input.re:37"),
      ("css-1lxiw91", 68, "input.re:38"),
      ("css-1ku91p0", 69, "input.re:39"),
      ("css-1mtj2oi", 70, "input.re:40"),
      ("css-7ojpzy", 71, "input.re:58"),
      ("css-a548s", 72, "input.re:65"),
      ("css-oenqum", 73, "input.re:69"),
      ("css-x5g54m", 74, "input.re:72"),
      ("css-c4ejjw", 75, "input.re:74"),
      ("css-qu4qej", 76, "input.re:75"),
      ("css-6s8jn9", 77, "input.re:76"),
      ("css-vcrx16", 78, "input.re:77"),
      ("css-pr3v8h", 79, "input.re:78"),
      ("css-1565bv4", 80, "input.re:79"),
      ("css-x8ag94", 81, "input.re:80"),
      ("css-50q4g6", 82, "input.re:81"),
      ("css-12adh8y", 83, "input.re:82"),
      ("css-1dr21kh", 84, "input.re:83"),
      ("css-3bsrz2", 85, "input.re:84"),
      ("css-93d0r7", 86, "input.re:85"),
      ("css-njht1l", 87, "input.re:89"),
      ("css-1tim1xj", 88, "input.re:90"),
    ]
  ];
  
  CSS.make("css-1l6si8l", []);
  CSS.make("css-1kettqy", []);
  CSS.make("css-16ir9wl", []);
  CSS.make("css-u1efrk", []);
  CSS.make("css-ovzn6e", []);
  CSS.make("css-1ptcpp5", []);
  CSS.make("css-1xguq4g", []);
  CSS.make("css-vesbv4", []);
  CSS.make("css-pqg0vc", []);
  CSS.make("css-x3cs8n", []);
  CSS.make("css-r789ap", []);
  CSS.make("css-fblnoh", []);
  CSS.make("css-ex0r5q", []);
  CSS.make("css-te2593", []);
  CSS.make("css-1dbe2vg", []);
  CSS.make("css-1hkv6ob", []);
  CSS.make("css-jqemen", []);
  CSS.make("css-uwdxm3", []);
  CSS.make("css-1cg8hoq", []);
  CSS.make("css-1fap94b", []);
  CSS.make("css-1g14djn", []);
  CSS.make("css-1elmmi3", []);
  CSS.make("css-q6907j", []);
  CSS.make("css-5lm79a", []);
  CSS.make("css-1h2nssu", []);
  CSS.make("css-1xl3d25", []);
  CSS.make("css-fxt6jp", []);
  CSS.make("css-14fj5nz", []);
  CSS.make("css-12kvy9a", []);
  CSS.make("css-puzlvo", []);
  CSS.make("css-1c2axhb", []);
  CSS.make("css-30rcuc", []);
  CSS.make("css-4whznp", []);
  CSS.make("css-194161v", []);
  CSS.make("css-1lxiw91", []);
  CSS.make("css-1ku91p0", []);
  CSS.make("css-1mtj2oi", []);
  
  let property = CSS.Types.TransitionProperty.make("margin-right");
  let timingFunction = `easeOut;
  let duration = `ms(200);
  let delay = `s(3);
  let property3 = CSS.Types.TransitionProperty.make("opacity");
  let behavior = `allowDiscrete;
  
  let fullTransition =
    CSS.Types.Transition.Value.make(
      ~property=CSS.Types.TransitionProperty.make("margin-right"),
      ~duration=`ms(200),
      (),
    );
  CSS.make(
    "css-7ojpzy",
    [("--1k5nkqd", CSS.Types.Transition.toString(fullTransition))],
  );
  
  let fullTransition2 =
    CSS.Types.Transition.Value.make(
      ~property=CSS.Types.TransitionProperty.all,
      (),
    );
  CSS.make(
    "css-a548s",
    [("--5hjr5g", CSS.Types.Transition.toString(fullTransition2))],
  );
  
  CSS.make(
    "css-oenqum",
    [
      ("--10mjkou", CSS.Types.TransitionProperty.toString(property)),
      ("--14ygdww", CSS.Types.Time.toString(duration)),
      (
        "--12cyna9",
        CSS.Types.TransitionTimingFunction.toString(timingFunction),
      ),
      ("--1x2gp5k", CSS.Types.Time.toString(delay)),
      ("--1khtlpk", CSS.Types.TransitionBehavior.toString(behavior)),
    ],
  );
  CSS.make(
    "css-x5g54m",
    [
      ("--1ezk5l2", CSS.Types.TransitionProperty.toString(property)),
      ("--1s6yp34", CSS.Types.Time.toString(duration)),
      (
        "--x9o0rp",
        CSS.Types.TransitionTimingFunction.toString(timingFunction),
      ),
      ("--fz6edc", CSS.Types.Time.toString(delay)),
      ("--pmgqix", CSS.Types.TransitionProperty.toString(property3)),
    ],
  );
  CSS.make(
    "css-c4ejjw",
    [("--1r4ih55", CSS.Types.TransitionProperty.toString(property))],
  );
  CSS.make(
    "css-qu4qej",
    [
      ("--18wd64n", CSS.Types.TransitionProperty.toString(property)),
      (
        "--zj4ay3",
        CSS.Types.TransitionTimingFunction.toString(timingFunction),
      ),
    ],
  );
  CSS.make(
    "css-6s8jn9",
    [
      ("--1vzjt6z", CSS.Types.TransitionProperty.toString(property)),
      ("--1pxcgve", CSS.Types.Time.toString(duration)),
      (
        "--k7e8e8",
        CSS.Types.TransitionTimingFunction.toString(timingFunction),
      ),
    ],
  );
  CSS.make(
    "css-vcrx16",
    [
      ("--1fdd4v9", CSS.Types.Time.toString(duration)),
      ("--zcyyh0", CSS.Types.Time.toString(delay)),
    ],
  );
  CSS.make(
    "css-pr3v8h",
    [
      ("--12p6ipc", CSS.Types.TransitionProperty.toString(property)),
      ("--qfxuca", CSS.Types.Time.toString(duration)),
      ("--15543cw", CSS.Types.Time.toString(delay)),
    ],
  );
  CSS.make(
    "css-1565bv4",
    [
      (
        "--1fc86n3",
        CSS.Types.TransitionTimingFunction.toString(timingFunction),
      ),
    ],
  );
  CSS.make("css-x8ag94", [("--g06xju", CSS.Types.Time.toString(delay))]);
  CSS.make(
    "css-50q4g6",
    [("--j6qcsa", CSS.Types.TransitionProperty.toString(property))],
  );
  CSS.make(
    "css-12adh8y",
    [
      ("--1tos5uo", CSS.Types.TransitionProperty.toString(property)),
      (
        "--175ktpi",
        CSS.Types.TransitionTimingFunction.toString(timingFunction),
      ),
    ],
  );
  CSS.make(
    "css-1dr21kh",
    [("--1nkke1s", CSS.Types.Time.toString(duration))],
  );
  CSS.make(
    "css-3bsrz2",
    [
      ("--1vwwkv0", CSS.Types.TransitionProperty.toString(property)),
      ("--13dsuph", CSS.Types.Time.toString(duration)),
    ],
  );
  CSS.make(
    "css-93d0r7",
    [
      ("--xb2yhd", CSS.Types.TransitionTimingFunction.toString(timingFunction)),
    ],
  );
  CSS.make(
    "css-50q4g6",
    [("--j6qcsa", CSS.Types.TransitionProperty.toString(property))],
  );
  CSS.make(
    "css-1dr21kh",
    [("--1nkke1s", CSS.Types.Time.toString(duration))],
  );
  CSS.make(
    "css-93d0r7",
    [
      ("--xb2yhd", CSS.Types.TransitionTimingFunction.toString(timingFunction)),
    ],
  );
  CSS.make(
    "css-njht1l",
    [("--19hpf4z", CSS.Types.TransitionProperty.toString(property))],
  );
  CSS.make(
    "css-1tim1xj",
    [("--17pfo6z", CSS.Types.Time.toString(duration))],
  );

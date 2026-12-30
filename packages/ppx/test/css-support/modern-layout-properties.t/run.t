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
  [@css ".css-1pr0kqn{place-content:center;}"];
  [@css ".css-j39jqz{place-content:start;}"];
  [@css ".css-jl9njp{place-content:end;}"];
  [@css ".css-1b8lk45{place-content:space-between;}"];
  [@css ".css-1d6wmhd{place-content:space-around;}"];
  [@css ".css-1y7la2r{place-content:space-evenly;}"];
  [@css ".css-1n4zbyc{place-content:stretch;}"];
  [@css ".css-v7fkta{place-content:center start;}"];
  [@css ".css-ourdi2{place-content:start end;}"];
  [@css ".css-unl21q{place-content:space-between center;}"];
  [@css ".css-19450mr{place-items:center;}"];
  [@css ".css-bcj68i{place-items:start;}"];
  [@css ".css-1y0rbjc{place-items:end;}"];
  [@css ".css-oscztj{place-items:stretch;}"];
  [@css ".css-1toemd4{place-items:baseline;}"];
  [@css ".css-1wc3lw6{place-items:center start;}"];
  [@css ".css-1unm5gp{place-items:start end;}"];
  [@css ".css-1ne1n3z{place-self:auto;}"];
  [@css ".css-1l82diw{place-self:center;}"];
  [@css ".css-j2a4ya{place-self:start;}"];
  [@css ".css-qrxmym{place-self:end;}"];
  [@css ".css-1ux7y2u{place-self:stretch;}"];
  [@css ".css-1qqatxk{place-self:center start;}"];
  [@css ".css-hdqlnk{place-self:start end;}"];
  [@css ".css-qjdeng{accent-color:auto;}"];
  [@css ".css-ev2t56{accent-color:red;}"];
  [@css ".css-zc9er8{accent-color:#ff0000;}"];
  [@css ".css-owekqj{accent-color:rgb(255, 0, 0);}"];
  [@css ".css-8noun4{touch-action:auto;}"];
  [@css ".css-1ch0aka{touch-action:none;}"];
  [@css ".css-1wv1as7{touch-action:pan-x;}"];
  [@css ".css-1dwr7ja{touch-action:pan-y;}"];
  [@css ".css-2s3fud{touch-action:manipulation;}"];
  [@css ".css-7qz130{touch-action:pan-x pan-y;}"];
  [@css ".css-j044o3{aspect-ratio:auto;}"];
  [@css ".css-2ehhmx{aspect-ratio:1 / 1;}"];
  [@css ".css-rpmrwr{aspect-ratio:16 / 9;}"];
  [@css ".css-rgtvob{aspect-ratio:0.5;}"];
  [@css.classes
    [
      ("css-1pr0kqn", 0, "input.re:4"),
      ("css-j39jqz", 1, "input.re:5"),
      ("css-jl9njp", 2, "input.re:6"),
      ("css-1b8lk45", 3, "input.re:7"),
      ("css-1d6wmhd", 4, "input.re:8"),
      ("css-1y7la2r", 5, "input.re:9"),
      ("css-1n4zbyc", 6, "input.re:10"),
      ("css-v7fkta", 7, "input.re:11"),
      ("css-ourdi2", 8, "input.re:12"),
      ("css-unl21q", 9, "input.re:13"),
      ("css-19450mr", 10, "input.re:16"),
      ("css-bcj68i", 11, "input.re:17"),
      ("css-1y0rbjc", 12, "input.re:18"),
      ("css-oscztj", 13, "input.re:19"),
      ("css-1toemd4", 14, "input.re:20"),
      ("css-1wc3lw6", 15, "input.re:21"),
      ("css-1unm5gp", 16, "input.re:22"),
      ("css-1ne1n3z", 17, "input.re:25"),
      ("css-1l82diw", 18, "input.re:26"),
      ("css-j2a4ya", 19, "input.re:27"),
      ("css-qrxmym", 20, "input.re:28"),
      ("css-1ux7y2u", 21, "input.re:29"),
      ("css-1qqatxk", 22, "input.re:30"),
      ("css-hdqlnk", 23, "input.re:31"),
      ("css-qjdeng", 24, "input.re:34"),
      ("css-ev2t56", 25, "input.re:35"),
      ("css-zc9er8", 26, "input.re:36"),
      ("css-owekqj", 27, "input.re:37"),
      ("css-8noun4", 28, "input.re:40"),
      ("css-1ch0aka", 29, "input.re:41"),
      ("css-1wv1as7", 30, "input.re:42"),
      ("css-1dwr7ja", 31, "input.re:43"),
      ("css-2s3fud", 32, "input.re:44"),
      ("css-7qz130", 33, "input.re:45"),
      ("css-j044o3", 34, "input.re:48"),
      ("css-2ehhmx", 35, "input.re:49"),
      ("css-rpmrwr", 36, "input.re:50"),
      ("css-rgtvob", 37, "input.re:51"),
    ]
  ];
  
  CSS.make("css-1pr0kqn", []);
  CSS.make("css-j39jqz", []);
  CSS.make("css-jl9njp", []);
  CSS.make("css-1b8lk45", []);
  CSS.make("css-1d6wmhd", []);
  CSS.make("css-1y7la2r", []);
  CSS.make("css-1n4zbyc", []);
  CSS.make("css-v7fkta", []);
  CSS.make("css-ourdi2", []);
  CSS.make("css-unl21q", []);
  
  CSS.make("css-19450mr", []);
  CSS.make("css-bcj68i", []);
  CSS.make("css-1y0rbjc", []);
  CSS.make("css-oscztj", []);
  CSS.make("css-1toemd4", []);
  CSS.make("css-1wc3lw6", []);
  CSS.make("css-1unm5gp", []);
  
  CSS.make("css-1ne1n3z", []);
  CSS.make("css-1l82diw", []);
  CSS.make("css-j2a4ya", []);
  CSS.make("css-qrxmym", []);
  CSS.make("css-1ux7y2u", []);
  CSS.make("css-1qqatxk", []);
  CSS.make("css-hdqlnk", []);
  
  CSS.make("css-qjdeng", []);
  CSS.make("css-ev2t56", []);
  CSS.make("css-zc9er8", []);
  CSS.make("css-owekqj", []);
  
  CSS.make("css-8noun4", []);
  CSS.make("css-1ch0aka", []);
  CSS.make("css-1wv1as7", []);
  CSS.make("css-1dwr7ja", []);
  CSS.make("css-2s3fud", []);
  CSS.make("css-7qz130", []);
  
  CSS.make("css-j044o3", []);
  CSS.make("css-2ehhmx", []);
  CSS.make("css-rpmrwr", []);
  CSS.make("css-rgtvob", []);

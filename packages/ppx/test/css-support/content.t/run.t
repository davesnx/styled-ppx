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
  [@css ".css-3tarnb{quotes:auto;}"];
  [@css ".css-2jurt6{content:\"►\" / \"\";}"];
  [@css ".css-iu71xb{content:\"\";}"];
  [@css ".css-peheg0{content:counter(ol);}"];
  [@css ".css-142tmvg{content:counter(count, decimal);}"];
  [@css ".css-1dg9p6d{content:counter(count, decimal) \") \";}"];
  [@css ".css-1ta2f0n{content:unset;}"];
  [@css ".css-1fvwcas{content:normal;}"];
  [@css ".css-6i1zwi{content:none;}"];
  [@css ".css-12kekub{content:url(\"http://www.example.com/test.png\");}"];
  [@css ".css-1ebquy2{content:linear-gradient(#e66465, #9198e5);}"];
  [@css
    ".css-1y1xe15{content:image-set(\"image1x.png\" 1x, \"image2x.png\" 2x);}"
  ];
  [@css
    ".css-136v0h3{content:url(\"../img/test.png\") / \"This is the alt text\";}"
  ];
  [@css ".css-1ybs9re{content:\"unparsed text\";}"];
  [@css ".css-15nixe4{content:counter(chapter_counter);}"];
  [@css ".css-qfn95v{content:counter(chapter_counter, upper-roman);}"];
  [@css ".css-jlf96n{content:counters(section_counter, \".\");}"];
  [@css
    ".css-1qowfc5{content:counters(section_counter, \".\", decimal-leading-zero);}"
  ];
  [@css ".css-1nuys5t{content:attr(href);}"];
  [@css ".css-1duqon7{content:attr(data-width px);}"];
  [@css ".css-1axlxxd{content:open-quote;}"];
  [@css ".css-1gmkjsv{content:close-quote;}"];
  [@css ".css-qwjp7y{content:no-open-quote;}"];
  [@css ".css-16xe4j7{content:no-close-quote;}"];
  [@css
    ".css-19khezf{content:\"prefix\" url(\"http://www.example.com/test.png\");}"
  ];
  [@css
    ".css-rbebpo{content:\"prefix\" url(\"/img/test.png\") \"suffix\" / \"Alt text\";}"
  ];
  [@css ".css-1joipbb{content:open-quote counter(chapter_counter);}"];
  [@css ".css-11u1qnv{content:inherit;}"];
  [@css ".css-1kpjgp2{content:initial;}"];
  [@css ".css-1qc6fta{content:revert;}"];
  [@css ".css-2fn38k{content:revert-layer;}"];
  [@css ".css-sogwh6{content:\"点\";}"];
  [@css ".css-95tta5{content:\"lola\";}"];
  [@css ".css-hl3o86{content:\" \";}"];
  [@css ".css-1fq4ad7{content:\"'\";}"];
  [@css ".css-1aaalug{content:\"\\\"\";}"];
  [@css ".css-skb3w3{content:attr(data-value);}"];
  [@css ".css-f2ntdr{content:attr(data-value raw-string);}"];
  [@css ".css-24ggq8{content:attr(data-value em);}"];
  [@css ".css-1aexmhe{content:attr(data-value px);}"];
  [@css ".css-8slpi7{content:\"→\";}"];
  [@css ".css-1q3kxod{content:\"←\";}"];
  [@css ".css-2ydvak{content:\"↑\";}"];
  [@css ".css-yhb1j3{content:\"↓\";}"];
  [@css ".css-1dsjodf{content:\"“\";}"];
  [@css ".css-rj4f4j{content:\"‘\";}"];
  [@css ".css-17lp698{content:\"’\";}"];
  [@css ".css-fboqtg{content:\"•\";}"];
  [@css ".css-1k60i2t{content:\"—\";}"];
  [@css ".css-1rqhmp8{content:\"…\";}"];
  [@css ".css-1wkfuyx{content:\"♥\";}"];
  [@css ".css-gobw34{content:\"✓\";}"];
  [@css ".css-18bjyah{content:\"✗\";}"];
  [@css ".css-1rqhmp8{content:\"✦\";}"];
  [@css ".css-c19xxq{content:\"\" attr(data-title) \"”\";}"];
  [@css ".css-sc3knn{content:\"→\" \" Click here\";}"];
  [@css ".css-18zfvdd{content:\"Step \" counter(step, decimal) \": \";}"];
  [@css ".css-181uk1m{content:\"💡\";}"];
  [@css ".css-ja2uiz{content:\"👍\";}"];
  [@css ".css-uc47ej{content:\"»\";}"];
  [@css ".css-5hf1si{content:\"§\";}"];
  [@css ".css-1hx2djb{content:\"→ \" attr(href);}"];
  [@css ".css-80r565{content:\"• \" counter(item, decimal) \" \";}"];
  [@css.classes
    [
      ("css-3tarnb", 0, "input.re:2"),
      ("css-2jurt6", 1, "input.re:4"),
      ("css-iu71xb", 2, "input.re:6"),
      ("css-peheg0", 3, "input.re:8"),
      ("css-142tmvg", 4, "input.re:9"),
      ("css-1dg9p6d", 5, "input.re:10"),
      ("css-1ta2f0n", 6, "input.re:11"),
      ("css-1fvwcas", 7, "input.re:14"),
      ("css-6i1zwi", 8, "input.re:15"),
      ("css-12kekub", 9, "input.re:18"),
      ("css-1ebquy2", 10, "input.re:19"),
      ("css-1y1xe15", 11, "input.re:20"),
      ("css-136v0h3", 12, "input.re:23"),
      ("css-1ybs9re", 13, "input.re:26"),
      ("css-15nixe4", 14, "input.re:29"),
      ("css-qfn95v", 15, "input.re:30"),
      ("css-jlf96n", 16, "input.re:32"),
      ("css-1qowfc5", 17, "input.re:33"),
      ("css-1nuys5t", 18, "input.re:36"),
      ("css-1duqon7", 19, "input.re:37"),
      ("css-1axlxxd", 20, "input.re:42"),
      ("css-1gmkjsv", 21, "input.re:43"),
      ("css-qwjp7y", 22, "input.re:44"),
      ("css-16xe4j7", 23, "input.re:45"),
      ("css-19khezf", 24, "input.re:49"),
      ("css-rbebpo", 25, "input.re:50"),
      ("css-1joipbb", 26, "input.re:52"),
      ("css-11u1qnv", 27, "input.re:55"),
      ("css-1kpjgp2", 28, "input.re:56"),
      ("css-1qc6fta", 29, "input.re:57"),
      ("css-2fn38k", 30, "input.re:58"),
      ("css-sogwh6", 31, "input.re:61"),
      ("css-95tta5", 32, "input.re:64"),
      ("css-hl3o86", 33, "input.re:67"),
      ("css-1fq4ad7", 34, "input.re:70"),
      ("css-1aaalug", 35, "input.re:71"),
      ("css-skb3w3", 36, "input.re:75"),
      ("css-f2ntdr", 37, "input.re:85"),
      ("css-24ggq8", 38, "input.re:86"),
      ("css-1aexmhe", 39, "input.re:87"),
      ("css-8slpi7", 40, "input.re:93"),
      ("css-1q3kxod", 41, "input.re:94"),
      ("css-2ydvak", 42, "input.re:95"),
      ("css-yhb1j3", 43, "input.re:96"),
      ("css-1dsjodf", 44, "input.re:99"),
      ("css-rj4f4j", 45, "input.re:102"),
      ("css-17lp698", 46, "input.re:103"),
      ("css-fboqtg", 47, "input.re:106"),
      ("css-1k60i2t", 48, "input.re:107"),
      ("css-1rqhmp8", 49, "input.re:108"),
      ("css-1wkfuyx", 50, "input.re:109"),
      ("css-gobw34", 51, "input.re:110"),
      ("css-18bjyah", 52, "input.re:111"),
      ("css-1rqhmp8", 53, "input.re:112"),
      ("css-c19xxq", 54, "input.re:115"),
      ("css-sc3knn", 55, "input.re:116"),
      ("css-18zfvdd", 56, "input.re:117"),
      ("css-181uk1m", 57, "input.re:120"),
      ("css-ja2uiz", 58, "input.re:121"),
      ("css-uc47ej", 59, "input.re:124"),
      ("css-5hf1si", 60, "input.re:125"),
      ("css-1hx2djb", 61, "input.re:140"),
      ("css-80r565", 62, "input.re:141"),
    ]
  ];
  
  CSS.make("css-3tarnb", []);
  
  CSS.make("css-2jurt6", []);
  
  CSS.make("css-iu71xb", []);
  
  CSS.make("css-peheg0", []);
  CSS.make("css-142tmvg", []);
  CSS.make("css-1dg9p6d", []);
  CSS.make("css-1ta2f0n", []);
  
  CSS.make("css-1fvwcas", []);
  CSS.make("css-6i1zwi", []);
  
  CSS.make("css-12kekub", []);
  CSS.make("css-1ebquy2", []);
  CSS.make("css-1y1xe15", []);
  
  CSS.make("css-136v0h3", []);
  
  CSS.make("css-1ybs9re", []);
  
  CSS.make("css-15nixe4", []);
  CSS.make("css-qfn95v", []);
  
  CSS.make("css-jlf96n", []);
  CSS.make("css-1qowfc5", []);
  
  CSS.make("css-1nuys5t", []);
  CSS.make("css-1duqon7", []);
  
  CSS.make("css-1axlxxd", []);
  CSS.make("css-1gmkjsv", []);
  CSS.make("css-qwjp7y", []);
  CSS.make("css-16xe4j7", []);
  
  CSS.make("css-19khezf", []);
  CSS.make("css-rbebpo", []);
  
  CSS.make("css-1joipbb", []);
  
  CSS.make("css-11u1qnv", []);
  CSS.make("css-1kpjgp2", []);
  CSS.make("css-1qc6fta", []);
  CSS.make("css-2fn38k", []);
  CSS.make("css-1ta2f0n", []);
  
  CSS.make("css-sogwh6", []);
  CSS.make("css-sogwh6", []);
  CSS.make("css-sogwh6", []);
  CSS.make("css-95tta5", []);
  CSS.make("css-95tta5", []);
  CSS.make("css-iu71xb", []);
  CSS.make("css-hl3o86", []);
  CSS.make("css-hl3o86", []);
  CSS.make("css-iu71xb", []);
  CSS.make("css-1fq4ad7", []);
  CSS.make("css-1aaalug", []);
  
  CSS.make("css-1nuys5t", []);
  CSS.make("css-skb3w3", []);
  
  CSS.make("css-f2ntdr", []);
  CSS.make("css-24ggq8", []);
  CSS.make("css-1aexmhe", []);
  
  CSS.make("css-8slpi7", []);
  CSS.make("css-1q3kxod", []);
  CSS.make("css-2ydvak", []);
  CSS.make("css-yhb1j3", []);
  
  CSS.make("css-1dsjodf", []);
  
  CSS.make("css-rj4f4j", []);
  CSS.make("css-17lp698", []);
  
  CSS.make("css-fboqtg", []);
  CSS.make("css-1k60i2t", []);
  CSS.make("css-1rqhmp8", []);
  CSS.make("css-1wkfuyx", []);
  CSS.make("css-gobw34", []);
  CSS.make("css-18bjyah", []);
  CSS.make("css-1rqhmp8", []);
  
  CSS.make("css-c19xxq", []);
  CSS.make("css-sc3knn", []);
  CSS.make("css-18zfvdd", []);
  
  CSS.make("css-181uk1m", []);
  CSS.make("css-ja2uiz", []);
  
  CSS.make("css-uc47ej", []);
  CSS.make("css-5hf1si", []);
  
  CSS.make("css-8slpi7", []);
  CSS.make("css-hl3o86", []);
  
  CSS.make("css-8slpi7", []);
  CSS.make("css-fboqtg", []);
  CSS.make("css-1k60i2t", []);
  CSS.make("css-1rqhmp8", []);
  CSS.make("css-1aaalug", []);
  CSS.make("css-1aaalug", []);
  CSS.make("css-gobw34", []);
  CSS.make("css-1wkfuyx", []);
  CSS.make("css-1hx2djb", []);
  CSS.make("css-80r565", []);

String escape round-trip tests. Verifies that characters requiring
backslash escaping inside CSS <string-token>s are correctly re-encoded
when the AST is rendered back to a CSS string. See
documents/string-escape-bug.md for context.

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
  [@css ".css-1aaalug{content:\"\\\"\";}"];
  [@css ".css-1gnqvgy{content:\"\\\\\";}"];
  [@css ".css-1fq4ad7{content:\"'\";}"];
  [@css ".css-w31pmi{content:\"a\\\"b\";}"];
  [@css ".css-19zexe5{content:\"before\\\\after\";}"];
  [@css ".css-1rka70b{content:\"line\\A one\";}"];
  [@css ".css-1k60i2t{content:\"—\";}"];
  [@css ".css-1d805cv [data-name=\"O\\\"Brien\"]{color:red;}"];
  [@css ".css-q6clj5{background-image:url(\"path/with\\\"quote.png\");}"];
  [@css ".css-igjjcx{background-image:url(\"path\\\\to\\\\file.png\");}"];
  [@css ".css-ytzsut{content:\"\\9 \";}"];
  [@css ".css-1fvzo6r{content:\"\\7F \";}"];
  [@css.classes
    [
      ("css-1aaalug", 0, "input.re:12"),
      ("css-1gnqvgy", 1, "input.re:16"),
      ("css-1fq4ad7", 2, "input.re:19"),
      ("css-w31pmi", 3, "input.re:22"),
      ("css-19zexe5", 4, "input.re:25"),
      ("css-1rka70b", 5, "input.re:30"),
      ("css-1k60i2t", 6, "input.re:34"),
      ("css-1d805cv", 7, "input.re:43"),
      ("css-q6clj5", 8, "input.re:47"),
      ("css-igjjcx", 9, "input.re:50"),
      ("css-ytzsut", 10, "input.re:55"),
      ("css-1fvzo6r", 11, "input.re:59"),
    ]
  ];
  
  CSS.make("css-1aaalug", []);
  
  CSS.make("css-1gnqvgy", []);
  
  CSS.make("css-1fq4ad7", []);
  
  CSS.make("css-w31pmi", []);
  
  CSS.make("css-19zexe5", []);
  
  CSS.make("css-1rka70b", []);
  
  CSS.make("css-1k60i2t", []);
  
  CSS.make("css-1fq4ad7", []);
  
  CSS.make("css-1d805cv", []);
  
  CSS.make("css-q6clj5", []);
  
  CSS.make("css-igjjcx", []);
  
  CSS.make("css-ytzsut", []);
  
  CSS.make("css-1fvzo6r", []);

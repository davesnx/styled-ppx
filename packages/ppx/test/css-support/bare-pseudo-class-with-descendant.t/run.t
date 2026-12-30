Coverage for the spec-correct alternatives to bare leading pseudo
selectors in `[%css]` blocks.

Bug-report-5 ("Disallow url in global" follow-up) reported an
`assert(false)` crash on `:hover { .child { ... } }`-style shapes. The
crash was a totality hole in `Selector_nesting.compute_new_prefix`'s
pseudo-compound branch. The structural fix replaces that branch with
strict CSS Nesting Level 1 §3.1 semantics (descendant-join) and rejects
bare leading pseudo selectors in `[%css]` with a precise error
(`bare-pseudo-class-error.t` covers the diagnostic).

This file covers the supported shapes — `&:hover { ... }` for compound,
deep nesting, and mixed compound/descendant inner chains.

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
  [@css ".css-jidbfi:hover .child{color:red;}"];
  [@css ".css-lqmbg6:hover span{color:blue;}"];
  [@css ".css-tmvfq9:hover .child{color:green;}"];
  [@css ".css-11y3ss5:hover:focus{color:yellow;}"];
  [@css ".css-10jpw4j:hover::after{color:orange;}"];
  [@css ".css-17m9kvi:hover .child .grandchild{color:purple;}"];
  [@css ".css-1sej7gh:hover .a .b .c .d{color:pink;}"];
  [@css ".css-2lei4n:hover .a:focus .b{color:brown;}"];
  [@css.classes
    [
      ("css-jidbfi", 0, "input.re:14"),
      ("css-lqmbg6", 1, "input.re:22"),
      ("css-tmvfq9", 2, "input.re:30"),
      ("css-11y3ss5", 3, "input.re:38"),
      ("css-10jpw4j", 4, "input.re:46"),
      ("css-17m9kvi", 5, "input.re:59"),
      ("css-1sej7gh", 6, "input.re:69"),
      ("css-2lei4n", 7, "input.re:84"),
    ]
  ];
  [@css.bindings
    [
      ("Input._amp_pseudo_with_class_descendant", "css-jidbfi"),
      ("Input._amp_pseudo_with_type_descendant", "css-lqmbg6"),
      ("Input._amp_pseudo_with_explicit_ampersand_descendant", "css-tmvfq9"),
      ("Input._amp_pseudo_with_compound_inner", "css-11y3ss5"),
      ("Input._amp_pseudo_with_pseudo_element_inner", "css-10jpw4j"),
      ("Input._amp_pseudo_three_levels", "css-17m9kvi"),
      ("Input._amp_pseudo_five_levels", "css-1sej7gh"),
      ("Input._amp_pseudo_mixed_inner", "css-2lei4n"),
    ]
  ];
  
  let _amp_pseudo_with_class_descendant = CSS.make("css-jidbfi", []);
  
  let _amp_pseudo_with_type_descendant = CSS.make("css-lqmbg6", []);
  
  let _amp_pseudo_with_explicit_ampersand_descendant =
    CSS.make("css-tmvfq9", []);
  
  let _amp_pseudo_with_compound_inner = CSS.make("css-11y3ss5", []);
  
  let _amp_pseudo_with_pseudo_element_inner = CSS.make("css-10jpw4j", []);
  
  let _amp_pseudo_three_levels = CSS.make("css-17m9kvi", []);
  
  let _amp_pseudo_five_levels = CSS.make("css-1sej7gh", []);
  
  let _amp_pseudo_mixed_inner = CSS.make("css-2lei4n", []);

A reference that `generate` resolves later keeps its sentinel in the rule. The
context hashes the text of the reference, and the value hash includes the
module that wrote it. The same text in one module is one atom; in two modules
it is two atoms.

  $ refmt --parse re --print ml m.re > m.ml
  $ ../../standalone.exe --env development --impl m.ml -o m.ml
  $ refmt --parse re --print ml a.re > a.ml
  $ ../../standalone.exe --env development --impl a.ml -o a.ml
  $ refmt --parse re --print ml b.re > b.ml
  $ ../../standalone.exe --env development --impl b.ml -o b.ml

  $ refmt --parse ml --print re m.ml
  [@css.bindings [("M.marker", "_iVOT1Gbzy")]];
  let marker = CSS.make("cx-marker _iVOT1Gbzy", []);
  $ refmt --parse ml --print re a.ml
  [@css.atoms
    [
      (
        "_c7fKuM4jHItlN1Y",
        ["._c7fKuM4jHItlN1Y.\000M.marker\000{color:red;}"],
        2,
        1,
        1,
        [
          ("ctx", "KuM4jH", "ctx\\0&.$(M.marker) | "),
          (
            "value",
            "ItlN1Y",
            "val\\07f\\0&.$(M.marker) | \\0color:red\\0module:A",
          ),
        ],
      ),
    ]
  ];
  [@css.bindings
    [
      ("A.one", "_i-hBSacgS _c7fKuM4jHItlN1Y"),
      ("A.two", "_iF5BwfB0U _c7fKuM4jHItlN1Y"),
    ]
  ];
  [@css.refs
    [("M.marker", "a.ml", 1, 21, 29), ("M.marker", "a.ml", 2, 21, 29)]
  ];
  let _ = M.marker;
  let one = CSS.make("cx-one _i-hBSacgS _c7fKuM4jHItlN1Y", []);
  let two = CSS.make("cx-two _iF5BwfB0U _c7fKuM4jHItlN1Y", []);
  $ refmt --parse ml --print re b.ml
  [@css.atoms
    [
      (
        "_c7fKuM4jHxFKIKY",
        ["._c7fKuM4jHxFKIKY.\000M.marker\000{color:red;}"],
        2,
        1,
        1,
        [
          ("ctx", "KuM4jH", "ctx\\0&.$(M.marker) | "),
          (
            "value",
            "xFKIKY",
            "val\\07f\\0&.$(M.marker) | \\0color:red\\0module:B",
          ),
        ],
      ),
    ]
  ];
  [@css.bindings [("B.one", "_iYCjrGRiJ _c7fKuM4jHxFKIKY")]];
  [@css.refs [("M.marker", "b.ml", 1, 21, 29)]];
  let _ = M.marker;
  let one = CSS.make("cx-one _iYCjrGRiJ _c7fKuM4jHxFKIKY", []);

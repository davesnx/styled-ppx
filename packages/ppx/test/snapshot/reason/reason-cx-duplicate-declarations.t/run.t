Same-property declaration grouping under [%css] extraction.

Atomic extraction hashes each declaration into its own class and dedups
identical classes keeping the first stylesheet position. Duplicate
declarations of the same property (last-wins overrides, vendor fallback
pairs like `display: -webkit-box; display: flex`) therefore used to
resolve by stylesheet position instead of source order — silently
diverging from the emotion runtime, which serializes the whole block
verbatim. Grouping every same-property declaration of a block into one
atom makes the winner an intra-atom decision, immune to position, dedup,
and cross-binding hash sharing. Single declarations keep the historical
atom shape and hash.

  $ ../../../standalone.exe --impl input.ml -o output.ml
  $ cat output.ml
  [@@@css "@property --ghjwlu{syntax:\"*\";inherits:false;}"]
  [@@@css ".css-f2pviz{color:blue;color:red;color:blue;}"]
  [@@@css ".css-7t2bin{display:-webkit-box;display:flex;}"]
  [@@@css ".css-jlqubq{color:blue;margin:0;color:red;}"]
  [@@@css
    ".css-1sxakjv{color:blue;}@media (min-width: 600px) {.css-1sxakjv{color:green;}}.css-1sxakjv{color:red;}"]
  [@@@css ".css-2czq8h{margin:0;margin-top:5px;margin:10px;}"]
  [@@@css ".css-zmvoi1:hover{color:blue;color:red;}"]
  [@@@css ".css-l3135n:hover{color:red;}.css-l3135n:hover{color:red;}"]
  [@@@css ".css-1j73dor{--Foo:1px;--foo:2px;}"]
  [@@@css ".css-1u5b6oa{color:red;}"]
  [@@@css ".css-kdl1zc{color:blue;color:red;}"]
  [@@@css ".css-guwzns{margin:0;margin:var(--ghjwlu);}"]
  [@@@css.classes
    [("css-f2pviz", 1, "input.ml:7");
    ("css-7t2bin", 2, "input.ml:11");
    ("css-jlqubq", 3, "input.ml:15");
    ("css-1sxakjv", 4, "input.ml:23");
    ("css-2czq8h", 5, "input.ml:28");
    ("css-zmvoi1", 6, "input.ml:31");
    ("css-l3135n", 7, "input.ml:35");
    ("css-1j73dor", 8, "input.ml:38");
    ("css-1u5b6oa", 9, "input.ml:44");
    ("css-kdl1zc", 10, "input.ml:48");
    ("css-guwzns", 11, "input.ml:53")]]
  [@@@css.bindings
    [("Input.dup", "css-f2pviz");
    ("Input.fallback", "css-7t2bin");
    ("Input.interleaved", "css-jlqubq");
    ("Input.mediaInterleaved", "css-1sxakjv");
    ("Input.shorthandReset", "css-2czq8h");
    ("Input.nested", "css-zmvoi1");
    ("Input.twice", "css-l3135n");
    ("Input.custom", "css-1j73dor");
    ("Input.A.x", "css-1u5b6oa");
    ("Input.B.x", "css-kdl1zc");
    ("Input.vars", "css-guwzns")]]
  let dup = CSS.make "css-f2pviz" []
  let fallback = CSS.make "css-7t2bin" []
  let interleaved = CSS.make "css-jlqubq" []
  let mediaInterleaved = CSS.make "css-1sxakjv" []
  let shorthandReset = CSS.make "css-2czq8h" []
  let nested = CSS.make "css-zmvoi1" []
  let twice = CSS.make "css-l3135n" []
  let custom = CSS.make "css-1j73dor" []
  module A = struct let x = CSS.make "css-1u5b6oa" [] end
  module B = struct let x = CSS.make "css-kdl1zc" [] end
  let c = "10px"
  let vars =
    CSS.make "css-guwzns" [("--ghjwlu", (CSS.Types.Margin.toString c))]

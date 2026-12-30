cx2 expansions inside nested expressions don't leak local binding names
into the cross-module bindings index. Only the top-level `let` whose rhs
contains the cx2 gets registered — local `let inner = ... in` bindings,
function args, and other inner expressions stay private.

  $ ../../../standalone.exe --impl input.ml -o output.ml
  $ cat output.ml
  [@@@css "@property --o7pgr5{syntax:\"*\";inherits:false;}"]
  [@@@css ".css-1jee521{color:red;}"]
  [@@@css ".css-1f1f9w6{color:var(--o7pgr5);}"]
  [@@@css.classes
    [("css-1jee521", 1, "input.ml:10"); ("css-1f1f9w6", 2, "input.ml:15")]]
  [@@@css.bindings
    [("Input.outer", "css-1jee521"); ("Input.make_button", "css-1f1f9w6")]]
  let outer = let inner = CSS.make "css-1jee521" [] in inner
  let make_button active =
    CSS.make "css-1f1f9w6" [("--o7pgr5", (CSS.Types.Color.toString active))]

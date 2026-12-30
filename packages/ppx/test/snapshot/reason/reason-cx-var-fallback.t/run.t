CSS3 `var(--name, fallback)` is admitted by the cx2 parser. The fallback
round-trips verbatim through the rendered stylesheet (linear-gradient,
nested `var()`, length values — anything goes inside the fallback slot).

  $ ../../../standalone.exe --impl input.ml -o output.ml
  $ cat output.ml
  [@@@css ".css-gum2my{color:var(--theme);}"]
  [@@@css ".css-1ikes9m{color:var(--theme-color, blue);}"]
  [@@@css ".css-1nnshtx{margin:var(--gap, 16px);}"]
  [@@@css
    ".css-1flja6l{background:var(--bg, linear-gradient(0deg, red, blue));}"]
  [@@@css ".css-1m8dt31{color:var(--theme, var(--fallback, red));}"]
  [@@@css.classes
    [("css-gum2my", 0, "input.ml:8");
    ("css-1ikes9m", 1, "input.ml:9");
    ("css-1nnshtx", 2, "input.ml:10");
    ("css-1flja6l", 3, "input.ml:13");
    ("css-1m8dt31", 4, "input.ml:17")]]
  [@@@css.bindings
    [("Input.plain", "css-gum2my");
    ("Input.withFallback", "css-1ikes9m");
    ("Input.lengthFallback", "css-1nnshtx");
    ("Input.complexFallback", "css-1flja6l");
    ("Input.nested", "css-1m8dt31")]]
  let plain = CSS.make "css-gum2my" []
  let withFallback = CSS.make "css-1ikes9m" []
  let lengthFallback = CSS.make "css-1nnshtx" []
  let complexFallback = CSS.make "css-1flja6l" []
  let nested = CSS.make "css-1m8dt31" []

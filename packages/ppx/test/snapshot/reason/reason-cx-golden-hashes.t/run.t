Golden hashes: a stable pin on the classNames produced for representative
[%css] shapes. Hashes are derived from the rendered rule text via Murmur2,
so any change to `Render` (whitespace, escaping, numeric formatting),
to atomization, or to Murmur2 cascades into every emitted className.

Without this pin, a no-op-intended refactor silently busts every cached
className downstream — browser caches, CDN caches, persisted DOM
identifiers all break. Update this test only when the change is intended;
the diff IS the blast radius.

  $ ../../../standalone.exe --impl input.ml -o output.ml
  $ cat output.ml
  [@@@css ".css-ox5t7d{color:red;}"]
  [@@@css ".css-16e1n2y{margin:10px;padding:20px;color:blue;}"]
  [@@@css ".css-1ix3tu{color:black;}.css-1ix3tu:hover{color:white;}"]
  [@@@css ".css-1glv41v .a{color:green;}.css-1glv41v .b{color:green;}"]
  [@@@css "@media (min-width: 768px) {.css-17b6jri .a{color:red;}}"]
  [@@@css ".css-13kkmet{width:1.5rem;opacity:0.5;}"]
  [@@@css ".css-1txdffm{color:var(--theme, blue);}"]
  [@@@css.classes
    [("css-ox5t7d", 0, "input.ml:12");
    ("css-16e1n2y", 1, "input.ml:15");
    ("css-1ix3tu", 2, "input.ml:22");
    ("css-1glv41v", 3, "input.ml:30");
    ("css-17b6jri", 4, "input.ml:39");
    ("css-13kkmet", 5, "input.ml:48");
    ("css-1txdffm", 6, "input.ml:54")]]
  [@@@css.bindings
    [("Input.solid", "css-ox5t7d");
    ("Input.multi", "css-16e1n2y");
    ("Input.hovered", "css-1ix3tu");
    ("Input.multiSel", "css-1glv41v");
    ("Input.withMedia", "css-17b6jri");
    ("Input.units", "css-13kkmet");
    ("Input.withFallback", "css-1txdffm")]]
  let solid = CSS.make "css-ox5t7d" []
  let multi = CSS.make "css-16e1n2y" []
  let hovered = CSS.make "css-1ix3tu" []
  let multiSel = CSS.make "css-1glv41v" []
  let withMedia = CSS.make "css-17b6jri" []
  let units = CSS.make "css-13kkmet" []
  let withFallback = CSS.make "css-1txdffm" []

Empty `[%css {||}]` bindings are minted as a unique className handle
with no extracted CSS rule. Consumer `&.$(name)` and `& .$(name)`
selectors must resolve to that handle, not silently drop.

Without this, the bug shape is: `let m = [%css {||}]` registers `m -> []`
in the per-file class registry, then `&.$(m) { ... }` resolves to an
empty class chain (`List.map(_, []) = []`), the `&.$(m)` qualifier is
gone from the extracted selector, and the rule applies unconditionally
to every consumer.

  $ cat > dune-project << EOF
  > (lang dune 3.10)
  > EOF

  $ cat > dune << EOF
  > (executable
  >  (name input)
  >  (libraries styled-ppx.native)
  >  (preprocess (pps styled-ppx)))
  > EOF

The empty binding `active` mints `css-babivq-active` (hash of module, scope
and binding name, then the label).
No `[@@@css ...]` is emitted for it — there's nothing to write. The
consumer `container`'s nested rule keeps the `.css-babivq-active` qualifier,
so `background: blue` only applies when the class is actually present
on the element.

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css
    ".css-1269osb{background:red;}.css-1269osb.css-zlnhoy{background:blue;}"
  ];
  [@css
    ".css-185k63{padding:1rem;}.css-185k63.css-1jcvpdb{border-color:blue;}.css-185k63.css-1t9q4wc{background:yellow;}"
  ];
  [@css ".css-1btjwui{display:flex;}.css-1btjwui .css-1x56c2i{color:black;}"];
  [@css.classes
    [
      ("css-1269osb", 0, "input.re:18"),
      ("css-185k63", 1, "input.re:34"),
      ("css-1btjwui", 2, "input.re:53"),
    ]
  ];
  [@css.bindings
    [
      ("Input.active", "css-zlnhoy"),
      ("Input.container", "css-1269osb"),
      ("Input.selected", "css-1jcvpdb"),
      ("Input.highlighted", "css-1t9q4wc"),
      ("Input.card", "css-185k63"),
      ("Input.actionButton", "css-1x56c2i"),
      ("Input.panel", "css-1btjwui"),
    ]
  ];
  
  let active = CSS.make("css-zlnhoy", []);
  
  let container = CSS.make("css-1269osb", []);
  
  let selected = CSS.make("css-1jcvpdb", []);
  let highlighted = CSS.make("css-1t9q4wc", []);
  
  let card = CSS.make("css-185k63", []);
  
  let actionButton = CSS.make("css-1x56c2i", []);
  
  let panel = CSS.make("css-1btjwui", []);
  
  let _ = (active, container, selected, highlighted, card, actionButton, panel);

  $ dune build

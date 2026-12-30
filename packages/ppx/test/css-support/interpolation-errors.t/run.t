Selector references and interpolation positions that blocks reject or
treat specially.

A function binding (here with two blocks, one per branch arm) cannot be
named in a selector: it is not a class name. A value with two blocks is
covered in `selector-ref-function.t`.

  $ refmt --parse re --print ml local.re > local.ml
  $ ../../standalone.exe --impl local.ml -o local.ml
  File "local.ml", line 3, characters 23-27:
  3 | let user = [%css "& .$(pick) { color: red; }"]
                             ^^^^
  Error: Selector interpolation `$(pick)` refers to a function. A selector needs a class name: bind one [%css] block to a value (`let pick = [%css "..."]`) or a string, and reference that.
  [1]

The same through a cross-module reference: the compiler rejects the typed
use `let _: CSS.styles = A.pick` (see `selector-ref-function.t`), and
`generate` rejects an index entry with two classes.

  $ refmt --parse re --print ml a.re > a.ml
  $ ../../standalone.exe --impl a.ml -o a.ml
  $ refmt --parse re --print ml b.re > b.ml
  $ ../../standalone.exe --impl b.ml -o b.ml
  $ refmt --parse ml --print re a.ml
  [@css ".css-19w38ez{width:1px;}"];
  [@css ".css-196nj62{width:2px;}"];
  [@css.classes [("css-19w38ez", 0, "a.ml:2"), ("css-196nj62", 1, "a.ml:2")]];
  [@css.bindings [("A.pick", "css-19w38ez css-196nj62")]];
  let pick = big =>
    big ? CSS.make("css-19w38ez", []) : CSS.make("css-196nj62", []);
  $ styled-ppx.generate a.ml b.ml
  styled-ppx: b.ml: selector reference `A.pick` names a binding with several [%css] blocks (css-19w38ez css-196nj62). A selector can only reference a binding with one block.
  [1]

A value binding whose one block interpolates is referenced by its one class. A
string binding in a selector is used as a class name, never as a type
selector.

  $ refmt --parse re --print ml refs.re > refs.ml
  $ ../../standalone.exe --impl refs.ml -o refs.ml
  $ refmt --parse ml --print re refs.ml
  [@css "@property --1qoh0ap{syntax:\"*\";inherits:false;}"];
  [@css ".css-140jqbf{color:var(--1qoh0ap);}"];
  [@css ".css-f5hw46.css-140jqbf{padding:1px;}"];
  [@css ".css-1nfyawc .span{color:red;}"];
  [@css.classes
    [
      ("css-140jqbf", 1, "refs.ml:2"),
      ("css-f5hw46", 2, "refs.ml:3"),
      ("css-1nfyawc", 3, "refs.ml:5"),
    ]
  ];
  [@css.bindings
    [
      ("Refs.tone", "css-140jqbf"),
      ("Refs.host", "css-f5hw46"),
      ("Refs.tagged", "css-1nfyawc"),
    ]
  ];
  let blue = CSS.blue;
  let tone =
    CSS.make("css-140jqbf", [("--1qoh0ap", CSS.Types.Color.toString(blue))]);
  let host = CSS.make("css-f5hw46", []);
  let tag = "span";
  let tagged = CSS.make("css-1nfyawc", []);

Interpolation in an at-rule prelude and in a pseudo-class argument:

  $ refmt --parse re --print ml media.re > media.ml
  $ ../../standalone.exe --impl media.ml -o media.ml
  File "media.ml", line 2, characters 21-41:
  2 | let a = [%css "@media (min-width: $(bp)) { color: red; }"]
                           ^^^^^^^^^^^^^^^^^^^^
  Error: Interpolation in @media preludes is not supported during static extraction. CSS custom properties (var()) are not valid in media query conditions. Inline the value directly.
  [1]

  $ refmt --parse re --print ml nth.re > nth.ml
  $ ../../standalone.exe --impl nth.ml -o nth.ml
  $ refmt --parse ml --print re nth.ml
  let n = 2;
  let a = [%ocaml.error "Parse error while reading token '$(n)'"];

A styled component cannot choose between declaration sets; only values
come from props.

  $ refmt --parse re --print ml styled.re > styled.ml
  $ ../../standalone.exe --impl styled.ml -o styled.ml
  File "styled.ml", line 4, characters 6-70:
  4 |       match big with | true -> "width: 500px" | false -> "width: 100%"]
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: Extracted dynamic styled components require a CSS string body.
  
  Example:
    [%styled.div (~color) => "color: $(color);"]
  
  More info: https://styled-ppx.vercel.app/reference/styled-components#derive-styles-from-props
  [1]

  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css ".css-1pimmys{color:black;}"];
  [@css "@media (max-width: 640px) {.css-1pimmys{color:gray;}}"];
  [@css ".css-1pimmys{padding:8px;}"];
  [@css.classes [("css-1pimmys", 2, "output.ml:1")]];
  [@css.bindings [("Output.card", "css-1pimmys")]];
  let card = CSS.make("css-1pimmys", []);
  module ResponsiveGlobals = {
    let to_string = () => "";
    [@warning "-27-32"]
    let makeProps = (~key=?, ()) => Js.Obj.empty();
    let make = _props => CSS.global_style_tag(to_string());
  };

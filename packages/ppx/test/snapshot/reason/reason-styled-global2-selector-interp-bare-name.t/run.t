  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css ".css-et98on{color:red;}"];
  [@css ".css-et98on{padding:10px;}"];
  [@css.classes [("css-et98on", 1, "output.ml:1")]];
  [@css.bindings [("Output.card", "css-et98on")]];
  let card = CSS.make("css-et98on", []);
  module Globals = {
    let to_string = () => "";
    [@warning "-27-32"]
    let makeProps = (~key=?, ()) => Js.Obj.empty();
    let make = _props => CSS.global_style_tag(to_string());
  };

  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "body .css-19l7wvj{font-weight:bold;}"];
  [@css ".css-19l7wvj{color:orange;}"];
  [@css.classes [("css-19l7wvj", 1, "output.ml:1")]];
  [@css.bindings [("Output.highlighted", "css-19l7wvj")]];
  let highlighted = CSS.make("css-19l7wvj", []);
  module Globals = {
    let to_string = () => "";
    [@warning "-27-32"]
    let makeProps = (~key=?, ()) => Js.Obj.empty();
    let make = _props => CSS.global_style_tag(to_string());
  };

  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "body .css-xm55jo{font-weight:bold;}"];
  [@css ".css-xm55jo{display:flex;color:red;margin:10px;}"];
  [@css.classes [("css-xm55jo", 1, "output.ml:1")]];
  [@css.bindings [("Output.multi", "css-xm55jo")]];
  let multi = CSS.make("css-xm55jo", []);
  module Globals = {
    let to_string = () => "";
    [@warning "-27-32"]
    let makeProps = (~key=?, ()) => Js.Obj.empty();
    let make = _props => CSS.global_style_tag(to_string());
  };

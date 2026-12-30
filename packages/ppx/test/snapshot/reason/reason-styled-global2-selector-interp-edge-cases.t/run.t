  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "body:not(.css-et98on){margin:0;}"];
  [@css ".css-et98on{background:var(--1rdts9a);}"];
  [@css ".css-1bb1n3d.css-et98on{color:white;}"];
  [@css ".container .css-et98on{color:var(--raax3p);}"];
  [@css ".css-et98on{padding:10px;}"];
  [@css ".css-1bb1n3d{border:1px solid;}"];
  [@css.classes
    [("css-et98on", 4, "output.ml:1"), ("css-1bb1n3d", 5, "output.ml:2")]
  ];
  [@css.bindings
    [("Output.card", "css-et98on"), ("Output.active", "css-1bb1n3d")]
  ];
  let card = CSS.make("css-et98on", []);
  let active = CSS.make("css-1bb1n3d", []);
  let bg = CSS.red;
  module CardGlobals = {
    let to_string = () =>
      (
        (
          (
            (
              ((":root{" ++ "--1rdts9a:") ++ CSS.Types.Background.toString(bg))
              ++ ";"
            )
            ++ "--raax3p:"
          )
          ++ CSS.Types.Color.toString(bg)
        )
        ++ ";"
      )
      ++ "}";
    [@warning "-27-32"]
    let makeProps = (~key=?, ()) => Js.Obj.empty();
    let make = _props => CSS.global_style_tag(to_string());
  };

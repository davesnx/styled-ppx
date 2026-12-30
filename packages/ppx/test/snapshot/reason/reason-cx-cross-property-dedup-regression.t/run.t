REGRESSION TEST — [%css] does not deduplicate one binding across different
CSS runtime types. See input.re for the full rationale.

  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml
  [@css "@property --1tn8yoz{syntax:\"*\";inherits:false;}"];
  [@css "@property --q9lg5m{syntax:\"*\";inherits:false;}"];
  [@css ".css-13fjt8q{margin-left:var(--1tn8yoz);padding-left:var(--q9lg5m);}"];
  [@css.classes [("css-13fjt8q", 2, "output.ml:3")]];
  [@css.bindings [("Output.layout", "css-13fjt8q")]];
  let lengthVar = CSS.px(10);
  let layout =
    CSS.make(
      "css-13fjt8q",
      [
        ("--1tn8yoz", CSS.Types.Margin.toString(lengthVar)),
        ("--q9lg5m", CSS.Types.Length.toString(lengthVar)),
      ],
    );

  $ as_standalone --impl input.ml -o output.ml
  $ cat output.ml
  let direct = let module _ = Css_types.Color in "Css_types.Color"
  module Length =
    struct
      type nonrec t = length
      let rule : t Rule.rule = Css_value_types.length
      let parse (input : string) =
        (Rule.parse_string rule input : (t, string) result)
      let to_string (value : t) =
        ((fun value -> String.concat " " [string_of_length value]) value : 
        string)
      let extract_interpolations (value : t) =
        ((fun value -> []) value : (string * string) list)
      let runtime_module_path = Some "Css_types.Length"
    end
  $ as_standalone --impl valid.ml -o valid.out.ml
  $ ocamlfind ocamlc -package styled-ppx.native -c valid.out.ml
  $ as_standalone --impl invalid.ml -o invalid.out.ml
  $ ocamlfind ocamlc -package styled-ppx.native -c invalid.out.ml 2>&1 | head -20
  File "invalid.out.ml", line 1, characters 23-40:
  1 | let _ = let module _ = Css_types.Missing in "Css_types.Missing"
                             ^^^^^^^^^^^^^^^^^
  Error: Unbound module Css_types.Missing

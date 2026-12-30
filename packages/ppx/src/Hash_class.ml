let hash = Murmur2.default
let nul_join parts = String.concat "\000" parts

(* What a block's class stands for: two blocks with the same key are the
   same block, pushed twice. *)
let block_key ~module_name ~scope ~binding content =
  nul_join [ module_name; String.concat "." scope; binding; content ]

let marker_key ~module_name ~scope name =
  block_key ~module_name ~scope ~binding:name "\000marker"

(* Four base36 characters of the module name, then [width] base36
   characters of the block's key. Every class of a module shares the
   prefix; [Css_file] widens the suffix past three characters when two
   blocks of one module would get the same class. *)
let block_hash ~width ~module_name key =
  Murmur2.base36 ~width:4 (Murmur2.murmur2 module_name)
  ^ Murmur2.base36 ~width (Murmur2.murmur2 key)

(* What a block variable stands for, as on main plus the module: the
   block's interpolated declarations with their selectors and at-rules
   ([context]), the interpolated path, its type, and its position when one
   declaration reads the path twice. Two blocks of one module with the same
   key share the variable; [Css_file] names it like a class, with
   [block_hash]. *)
let variable_key ~module_name ~context ~type_key ~occurrence ~total path =
  nul_join
    [
      module_name;
      context;
      path;
      type_key;
      (if total > 1 then string_of_int occurrence else "");
    ]

let variable ~namespace ~type_key path =
  hash (nul_join [ namespace; path; type_key ])

let variable_for_occurrence ~namespace ~type_key ~occurrence ~total path =
  let name = variable ~namespace ~type_key path in
  if total > 1 then Printf.sprintf "%s_%d" name occurrence else name

let scoped_namespace ~kind ~module_name ~scope ~rendered_rules =
  let scope_key = String.concat "." scope in
  let rules_key = String.concat "\n" rendered_rules in
  nul_join [ kind; module_name; scope_key; hash rules_key ]

let keyframe_name rendered_body =
  Printf.sprintf "keyframe-%s" (hash rendered_body)

let global_key rendered_rule = Printf.sprintf "global-%s" (hash rendered_rule)

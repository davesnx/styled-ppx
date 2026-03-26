#!/usr/bin/env python3

from __future__ import annotations

import re
import subprocess
import sys
import tempfile
from collections import OrderedDict
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
PARSER_PATH = ROOT / "packages/css-grammar/lib/Parser.ml"
CSS_TYPES_PATH = ROOT / "packages/runtime/native/shared/Css_types.ml"
AUDIT_PATH = ROOT / "packages/runtime/test/Css_types_witness_audit.ml"

BEGIN_MARKER = "(* BEGIN generated witness modules *)"
END_MARKER = "(* END generated witness modules *)"

# Conservative aliases where the existing runtime module already provides
# a suitable `type t` and `toString` implementation.
ALIAS_MODULES = {
    "BgImage": "BackgroundImage",
    "BgPosition": "BackgroundPosition",
    "BgSize": "BackgroundSize",
    "ClipSource": "Url",
    "MaskSource": "Url",
    "ImageTags": "Direction",
    "BoxAlign": "AlignItems",
    "BoxFlex": "FlexGrow",
    "BoxLines": "FlexWrap",
    "BoxPack": "JustifyContent",
    "FillOpacity": "Opacity",
    "StrokeOpacity": "Opacity",
    "OutlineRadius": "BorderRadius",
    "PageBreakAfter": "BreakAfter",
    "PageBreakBefore": "BreakBefore",
    "PageBreakInside": "BreakInside",
    "MozAppearance": "Appearance",
    "WebkitAppearance": "Appearance",
    "MozBackgroundClip": "BackgroundClip",
    "WebkitBackgroundClip": "BackgroundClip",
    "MozUserSelect": "UserSelect",
    "WebkitUserSelect": "UserSelect",
    "WebkitMaskImage": "MaskImage",
    "WebkitMaskPosition": "MaskPosition",
    "WebkitMaskRepeat": "MaskRepeat",
    "WebkitTapHighlightColor": "Color",
}


def read_text(path: Path) -> str:
    return path.read_text(encoding="utf-8")


def indent(text: str, prefix: str) -> str:
    return "\n".join(
        prefix + line if line else prefix.rstrip() for line in text.splitlines()
    )


def uncapitalize_module_name(name: str) -> str:
    return name[:1].lower() + name[1:]


def strip_generated_section(text: str) -> str:
    if BEGIN_MARKER in text and END_MARKER in text:
        start = text.index(BEGIN_MARKER)
        end = text.index(END_MARKER) + len(END_MARKER)
        stripped = text[:start].rstrip() + "\n"
        if end < len(text):
            stripped += text[end:].lstrip("\n")
        return stripped
    return text


def extract_types_and_helpers(parser_text: str) -> str:
    start = parser_text.index("type length =")
    end = parser_text.index("\ntype kind =")
    section = parser_text[start:end].rstrip()
    return section.replace("Float.to_string", "Kloth.Float.to_string")


def scan_top_level_module_blocks(parser_text: str) -> OrderedDict[str, str]:
    lines = parser_text.splitlines()
    blocks: OrderedDict[str, str] = OrderedDict()
    i = 0
    while i < len(lines):
        match = re.match(r"^module\s+([A-Za-z0-9_]+)\s*=", lines[i])
        if not match:
            i += 1
            continue
        name = match.group(1)
        start = i
        i += 1
        while i < len(lines) and not re.match(r"^(module|let)\s+", lines[i]):
            i += 1
        block = "\n".join(lines[start:i]).rstrip()
        blocks[name] = block + "\n"
    return blocks


def extract_registry_modules(parser_text: str) -> OrderedDict[str, str]:
    pattern = re.compile(
        r"\b(Property|Value|Function|Media_query)\s+\"([^\"]+)\"\s*,\s*pack_module\s+\(module\s+([A-Za-z0-9_]+)\)",
        re.S,
    )
    modules: OrderedDict[str, str] = OrderedDict()
    for kind, css_name, module_name in pattern.findall(parser_text):
        key = f"property_{css_name}" if kind == "Property" else css_name
        modules[module_name] = key
    return modules


def extract_witness_modules(
    raw_blocks: OrderedDict[str, str],
) -> OrderedDict[str, tuple[str, str]]:
    witnesses: OrderedDict[str, tuple[str, str]] = OrderedDict()
    witness_re = re.compile(r"\(module\s+Css_types\.([A-Za-z0-9_]+)\)")
    for parser_module, block in raw_blocks.items():
        match = witness_re.search(block)
        if match:
            witnesses[match.group(1)] = (parser_module, block)
    return witnesses


def expand_spec_modules(input_text: str) -> str:
    with tempfile.TemporaryDirectory() as tmp_dir:
        tmp_path = Path(tmp_dir)
        input_path = tmp_path / "input.ml"
        output_path = tmp_path / "output.ml"
        input_path.write_text(input_text, encoding="utf-8")
        subprocess.run(
            [
                "opam",
                "exec",
                "--",
                "dune",
                "exec",
                "./packages/css-grammar/test/snapshots/as_standalone.exe",
                "--",
                "--impl",
                str(input_path),
                "-o",
                str(output_path),
            ],
            cwd=ROOT,
            check=True,
        )
        return output_path.read_text(encoding="utf-8")


def scan_expanded_module_blocks(expanded_text: str) -> OrderedDict[str, str]:
    lines = expanded_text.splitlines()
    blocks: OrderedDict[str, str] = OrderedDict()
    i = 0
    while i < len(lines):
        match = re.match(r"^module\s+([A-Za-z0-9_]+)\s*=$", lines[i])
        if not match or i + 1 >= len(lines) or lines[i + 1].strip() != "struct":
            i += 1
            continue
        name = match.group(1)
        start = i
        i += 2
        while i < len(lines) and lines[i] != "  end":
            i += 1
        if i >= len(lines):
            raise RuntimeError(f"Unterminated expanded module block for {name}")
        blocks[name] = "\n".join(lines[start : i + 1]) + "\n"
        i += 1
    return blocks


def extract_to_string_block(expanded_block: str, type_name: str, first: bool) -> str:
    lines = expanded_block.splitlines()
    start = next(
        idx
        for idx, line in enumerate(lines)
        if line.startswith("    let to_string (value : t) =")
    )
    end = next(
        idx
        for idx, line in enumerate(lines[start + 1 :], start + 1)
        if line.startswith("    let extract_interpolations")
    )
    function_lines = [
        line[4:] if line.startswith("    ") else line for line in lines[start:end]
    ]
    prefix = "let rec" if first else "and"
    function_lines[0] = f"{prefix} string_of_{type_name} (value : {type_name}) ="
    text = "\n".join("  " + line if line else "" for line in function_lines)
    text = re.sub(r"\[@explicit_arity\s*\]", "", text)
    return text


def build_registry_registration_source(registry_modules: OrderedDict[str, str]) -> str:
    entries = []
    for parser_module, key in registry_modules.items():
        type_name = uncapitalize_module_name(parser_module)
        entries.append(
            f'    register "{key}" (fun obj -> string_of_{type_name} (Obj.obj obj : {type_name}));'
        )
    body = "\n".join(entries + ["    ()"])
    return (
        """  let () =
    let register key to_string_from_ast =
      Hashtbl.replace registry_tbl key (Pack_serializer { to_string_from_ast })
    in
"""
        + body
    )


REGISTRY_PRELUDE = """  type packed_serializer =
    | Pack_serializer : { to_string_from_ast : Obj.t -> string } -> packed_serializer

  let registry_tbl : (string, packed_serializer) Hashtbl.t = Hashtbl.create 1200

  let to_string_from_registry_ast (type_name : string) (ast_obj : Obj.t) : string =
    match Hashtbl.find_opt registry_tbl type_name with
    | Some (Pack_serializer { to_string_from_ast }) -> to_string_from_ast ast_obj
    | None -> failwith ("No serializer found in generated registry for: " ^ type_name)
"""


def build_generated_section(
    parser_text: str,
    registry_modules: OrderedDict[str, str],
    witness_modules: OrderedDict[str, tuple[str, str]],
    expanded_blocks: OrderedDict[str, str],
    manual_modules: set[str],
) -> str:
    types_and_helpers = extract_types_and_helpers(parser_text)
    function_blocks = []
    for index, parser_module in enumerate(registry_modules):
        expanded_block = expanded_blocks[parser_module]
        type_name = uncapitalize_module_name(parser_module)
        function_blocks.append(
            extract_to_string_block(expanded_block, type_name, first=index == 0)
        )
    generated_wrappers = []
    for witness_module, (parser_module, _) in witness_modules.items():
        if witness_module in manual_modules:
            continue
        alias_target = ALIAS_MODULES.get(witness_module)
        if alias_target is not None and alias_target in manual_modules:
            generated_wrappers.append(f"module {witness_module} = {alias_target}")
            continue
        type_name = uncapitalize_module_name(parser_module)
        generated_wrappers.append(
            "\n".join(
                [
                    f"module {witness_module} = struct",
                    f"  type t = Witness_generated.{type_name}",
                    f"  let toString = Witness_generated.string_of_{type_name}",
                    "end",
                ]
            )
        )

    witness_module = "\n\n".join(
        [
            "module Witness_generated = struct",
            '  [@@@ocaml.warning "-26-27-39-53"]',
            indent(types_and_helpers, "  "),
            "",
            REGISTRY_PRELUDE,
            "",
            "\n\n".join(function_blocks),
            "",
            build_registry_registration_source(registry_modules),
            "end",
            "",
            "\n\n".join(generated_wrappers),
        ]
    ).rstrip()

    return f"{BEGIN_MARKER}\n\n{witness_module}\n\n{END_MARKER}\n"


def update_css_types(generated_section: str) -> None:
    current = read_text(CSS_TYPES_PATH)
    if BEGIN_MARKER in current and END_MARKER in current:
        start = current.index(BEGIN_MARKER)
        end = current.index(END_MARKER) + len(END_MARKER)
        updated = current[:start].rstrip() + "\n\n" + generated_section
        if end < len(current):
            updated += current[end:]
    else:
        updated = current.rstrip() + "\n\n" + generated_section
    CSS_TYPES_PATH.write_text(updated, encoding="utf-8")


def update_audit_file(witness_modules: OrderedDict[str, tuple[str, str]]) -> None:
    module_lines = "\n".join(
        f"  (module Css_types.{module_name});" for module_name in witness_modules
    )
    contents = f"""(* This file is generated by scripts/generate_css_types_witnesses.py. *)

module type Witness = sig
  type t
  val toString : t -> string
end

let _all_witness_modules : (module Witness) list = [
{module_lines}
]
"""
    AUDIT_PATH.write_text(contents, encoding="utf-8")


def main() -> int:
    parser_text = read_text(PARSER_PATH)
    raw_blocks = scan_top_level_module_blocks(parser_text)
    registry_modules = extract_registry_modules(parser_text)

    missing_raw_blocks = [name for name in registry_modules if name not in raw_blocks]
    if missing_raw_blocks:
        raise RuntimeError(
            "Missing raw module blocks for registry modules: "
            + ", ".join(missing_raw_blocks[:20])
        )

    synthetic_input = (
        "\n\n".join(raw_blocks[name].rstrip() for name in registry_modules) + "\n"
    )
    expanded_text = expand_spec_modules(synthetic_input)
    expanded_blocks = scan_expanded_module_blocks(expanded_text)

    missing_expanded_blocks = [
        name for name in registry_modules if name not in expanded_blocks
    ]
    if missing_expanded_blocks:
        raise RuntimeError(
            "Missing expanded module blocks: " + ", ".join(missing_expanded_blocks[:20])
        )

    witness_modules = extract_witness_modules(raw_blocks)

    manual_css_types = strip_generated_section(read_text(CSS_TYPES_PATH))
    manual_modules = set(
        re.findall(r"^module\s+([A-Z][A-Za-z0-9_]*)\b", manual_css_types, re.M)
    )

    for witness_module, alias_target in ALIAS_MODULES.items():
        if alias_target not in manual_modules:
            raise RuntimeError(
                f"Alias target {alias_target} for {witness_module} is missing"
            )

    generated_section = build_generated_section(
        parser_text,
        registry_modules,
        witness_modules,
        expanded_blocks,
        manual_modules,
    )
    update_css_types(generated_section)
    update_audit_file(witness_modules)

    generated_wrappers = [
        module_name
        for module_name in witness_modules
        if module_name not in manual_modules
    ]
    print(
        f"Updated {CSS_TYPES_PATH.relative_to(ROOT)} and {AUDIT_PATH.relative_to(ROOT)} "
        f"for {len(registry_modules)} registry modules and {len(generated_wrappers)} missing witness modules.",
        file=sys.stderr,
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

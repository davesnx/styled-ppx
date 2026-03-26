# CSS Grammar Audit — Generate.re & Parser.ml

Audit of `packages/css-grammar/ppx/Generate.re` and `packages/css-grammar/lib/Parser.ml`: usage patterns, architecture, and cleanup.

## Generate.re

### Architecture

`Generate.re` is a PPX functor `Make(Builder: Ppxlib.Ast_builder.S)` with **two external entry points**, both called exclusively from `Css_grammar_ppx.re`:

| Entry Point | PPX Extension | Purpose |
|---|---|---|
| `generate_spec_module` | `[%spec_module "..."]` | Generates a full module: `type t`, `rule`, `parse`, `to_string`, `extract_interpolations`, `runtime_module_path` |
| `make_value` | `[%spec "..."]` | Generates a parser combinator expression |

### Internal Patterns

- **Type generation** (`create_type_parser`): Walks the CSS spec AST → OCaml type definitions using polymorphic variants
- **Parser generation** (`make_value`): Walks the same AST → combinator-based parser expressions
- **Interpolation extraction** (`generate_extract_interpolations_function`): Generates code to extract `(name, type_path)` pairs from parsed CSS values, with type-safe module path verification via `[%module_path]`
- **Three-tier type classification** (`spec_names`):
  - `Valid` — proper runtime types (e.g., `length`, `angle`, `time`)
  - `Primitive` — unwrap to OCaml primitives (e.g., `integer` → `int`, `string` → `string`)
  - `Invalid` — unimplemented, produce `unit` placeholder

### Note on `apply_modifier`

`apply_modifier` is defined twice intentionally:
- Line ~263: generates **type expressions** (`core_type`)
- Line ~434: generates **runtime parser expressions** (`expression`)

### Cleanup Applied

**3 dead functions deleted:**

| Function | Reason |
|---|---|
| `create_variant_name` | Never called anywhere |
| `spec_contains_interpolation` | Superseded by `spec_may_contain_interpolation` (which also handles delegated types) |
| `kebab_case_to_pascal_case` | Never called; superseded by `kebab_to_pascal_case` |

**6 duplicate function definitions deleted** (second copies that shadowed identical first copies):

| Function | Kept at | Removed from |
|---|---|---|
| `txt` | top of module | mid-module |
| `is_function` | top of module | mid-module |
| `function_value_name` | top of module | mid-module |
| `property_value_name` | top of module | mid-module |
| `value_of_delimiter` | top of module | mid-module |
| `value_name_of_css` | top of module | mid-module |

**Net reduction: ~78 lines** (1327 → 1249).

---

## Parser.ml

### Architecture

**Structure (15,454 lines):**

| Section | Lines | Content |
|---|---|---|
| `module type RULE` | 1–9 | The RULE signature |
| Type definitions | 11–6031 | 1,046 mutually recursive types (one giant `type ... and ...` block) |
| Infrastructure | 6032–6133 | `kind`, `packed_rule`, registry, `pack_rule`, `pack_module`, helpers |
| Module definitions | 6134–15294 | ~1,040 modules (each via `[%spec_module "CSS syntax"]`) |
| Registry list | ~14295–15294 | `registry` list linking CSS names to modules |
| API functions | 15296–15454 | `check_property`, `parse`, `find_property`, etc. |

### How It's Consumed

- **PPX code** (`packages/ppx/src/`): Primary consumer. `Property_to_runtime.re` aliases it as `module Property_parser = Css_grammar.Parser;` and uses ~376 property rule bindings.
- **Tests** (`packages/css-grammar/test/`): `Parser_test.re` and `Interpolation_extraction_test.re`.
- **Runtime** (`packages/runtime/`): Zero direct references.

### Key External Functions

| Function | Used By |
|---|---|
| `check_property` | `ppx.re`, `Property_to_string.re` |
| `suggest_property_name` | `ppx.re`, `Css_to_runtime.re` |
| `parse` | `Property_to_runtime.re`, `Property_to_string.re` |
| `parse_at_rule_prelude` | `Css_to_runtime.re` |
| `find_property` | `Property_to_types.re` |
| `get_interpolation_types` | `Css_file.re` |

### Property Coverage

| Category | Count | Percentage |
|---|---|---|
| Properties with direct PPX code generation | 376 | 55% |
| Properties with validation-only (via registry) | 304 | 45% |
| **Total** | **680** | **100%** |

The 304 validation-only properties are still reachable through the `property_registry` hashtable used by `check_property` — they **cannot** be deleted.

### Types Referenced Outside Parser.ml

Only **1 type** is referenced as a type outside Parser.ml: `calc_sum` (used in `Property_to_string.re`). All other types are consumed indirectly as return values of rule parsers.

### Unused Code

**No dead types or modules found.** All 1,046 types participate in the mutually recursive block and are reachable through either:
1. Direct PPX references (376 properties)
2. Dynamic registry lookup via `check_property`/`find_property` (304 properties)
3. Building blocks for other types (368 non-property types like `color`, `position`, `gradient`)

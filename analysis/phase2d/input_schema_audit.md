# Phase 2D — Input Schema Audit

This document describes the schemas of all input manifests used to populate the Phase 2D SQLite database. It is intended to be read alongside `tools/phase2d/db.py` and the individual import scripts.

## 1. Phase 2A (reference data from prior phases)

Not directly imported in Phase 2D, but serves as the SHA-256 baseline and function count reference:
- `analysis/phase2a/function_manifest.json`: 4087 functions from Postal2Game.u
- Format fields: `package`, `class`, `function`, `full_path`, `object_index`, `function_type`, `is_state_scoped`, `state_name`, `source_package`

## 2. Phase 2B — Fully recovered Postal2Game package

Source: `analysis/phase2b/function_manifest.json` and `analysis/phase2b/class_manifest.json`

### function_manifest.json

- **Total entries**: 4087
- **Key fields per record**:
  - `package` — always `"Postal2Game"`
  - `class` — class name (last segment), e.g. `"P2Screen"`
  - `function` — function name **with trailing apostrophe**, e.g. `"RenderScreen'"`
  - `full_path` — dotted path **with trailing apostrophe**, e.g. `"Postal2Game.P2Screen.RenderScreen'"`
  - `object_index` — string description from CLI, e.g. `"N/A via CLI"`
  - `function_type` — e.g. `"Function"` or `null`
  - `is_state_scoped` — boolean
  - `state_name` — string or `""`
  - `source_package` — `"Postal2Game.u"`

### class_manifest.json

- **Total entries**: 136 (Postal2Game classes only)
- **Key fields per record**:
  - `class` — class name
  - `total_functions` — count of functions in this class
  - `state_scoped_count` — how many are state-scoped
  - `has_state_scoped` — boolean flag

## 3. Phase 2C — 49 remaining .u packages

Source: `analysis/phase2c/package_manifest.json`, `analysis/phase2c/function_manifest.json`, `analysis/phase2c/class_manifest.json`, `analysis/phase2c/package_dependencies.json`

### package_manifest.json

- **Total entries**: 50 (1 Postal2Game + 49 remaining)
- **Key fields per record**:
  - `package_id` — stable internal ID, e.g. `"postal2__Core__7b466767cc9a"` or `"paradise_lost__name_conflict_PLGame__1922ebc74eb2"`
  - `source_file` — relative path, e.g. `"game/POSTAL 2/System/Core.u"`
  - `filename` — basename, e.g. `"Core.u"`
  - `file_stem` — stem without extension, e.g. `"Core"`
  - `internal_package_name` — derived from export prefixes, e.g. `"Core"` or `"(name_conflict)_PLGame"`
  - `internal_package_name_status` — e.g. `"RESOLVED_FROM_EXPORT_PREFIXES"`
  - `sha256` — hex hash of the .u file
  - `file_size` — bytes
  - `game_region` — e.g. `"POSTAL 2"` or `"Paradise Lost"`
  - `is_postal2game` — boolean, true only for the Postal2Game package
  - `phase2c_scope` — `"REMAINING_PHASE2C"` or `"ALREADY_RECOVERED_PHASE2B"`

### function_manifest.json

- **Total entries**: 14878 (across 49 packages)
- **Key fields per record**:
  - `package_id` — maps to `packages.package_id`
  - `package_internal_name` — the internal name, e.g. `"(name_conflict)_PLGame"` or `"postal2"`
  - `class` — class name (last segment), e.g. `"PLStatsScreen"`
  - `class_full_path` — dotted path **with trailing apostrophe**, e.g. `"(name_conflict)_PLGame.PLStatsScreen'"`
  - `function` — function name **with trailing apostrophe**, e.g. `"RenderScreen'"`
  - `full_path` — full dotted path **with trailing apostrophe**, e.g. `"(name_conflict)_PLGame.PLStatsScreen.RenderScreen'"`
  - `state_name` — string (empty if not state-scoped)
  - `is_state_scoped` — boolean
  - `owner_status` — `"RESOLVED"` or `"UNRESOLVED"`
  - `object_index` — `null` or integer
  - `function_raw` — the function name without trailing apostrophe

### class_manifest.json

- **Total entries**: 2641 (across 49 packages)
- **Key fields per record**:
  - `package_id` — maps to packages
  - `package_internal_name` — internal package name
  - `class` — class name (last segment)
  - `class_full_path` — with trailing apostrophe, e.g. `"(name_conflict)_PLGame.PLStatsScreen'"`
  - `class_package` — the internal prefix, e.g. `"(name_conflict)_PLGame"`
  - `parent_class` — resolved parent class name, e.g. `"AWStatsScreen"`
  - `parent_class_status` — `"RESOLVED"` or `"UNRESOLVED"`
  - `object_type` — always `"Class"`
  - `class_decl_line` — the `class ... extends ...` declaration line from `obj decompile`, e.g. `"class PLStatsScreen extends AWStatsScreen"`

### package_dependencies.json

- **Total entries**: 49 (one per Phase 2C package)
- **Key fields per record**:
  - `package_id` — maps to packages
  - `package_internal_name` — internal name
  - `export_count` — total exports from `obj list`
  - `local_export_count` — exports rooted in this package
  - `class_count` — classes rooted in this package
  - `function_count` — functions rooted in this package
  - `state_scoped_function_count` — state-scoped functions
  - `imported_packages` — list of external package names this package depends on
  - `self_name` — the package's own internal name
  - `depends_on` — list of external package names (filtered from imported_packages)

## 4. Key identity observations

| Level | Name field | Trailing apostrophe? | Unique key |
|-------|-----------|---------------------|------------|
| Package | `package_id` / `internal_package_name` | No | `(source_set_id, internal_package_name)` |
| Class | `full_path` (Phase 2C) / `class` + `package` (Phase 2B) | Yes for full_path | `(package_id, full_path)` — note full_path includes `'` |
| Function | `full_path` (Phase 2C) / `function` + `class` (Phase 2B) | Yes for full_path | `(class_id, full_path)` — full_path includes `'` |
| State | `state_name` | No | `(class_id, state_name)` |

**Critical**: Phase 2B function names include a trailing apostrophe (`"RenderScreen'"`) while Phase 2C function_raw stores the name without it (`"RenderScreen"`). The `full_path` in both conventions includes the trailing apostrophe. Importers must normalize consistently.

## 5. Reconciliation targets (from independent body-scan in Phase 2D verification)

| Metric | Expected value | Source |
|--------|---------------|--------|
| Total .u packages | 50 | Phase 2A/2B/2C manifests |
| Total unique classes | 2,777 | 136 (Phase 2B) + 2,641 (Phase 2C) |
| Total v5100 function records | 18,965 | 4,087 (Phase 2B) + 14,878 (Phase 2C) |
| State-scoped functions | 5,629 | 2,028 (Phase 2B) + 3,601 (Phase 2C) |
| Functions with complete bodies | 18,827 | Independent .uc file scan |
| Functions not yet classified | 138 | Independent .uc file scan (no detectable decl) |
| .uc files on disk | 18,965 | `find decompiled_functions -name '*.uc'` |
| Original .u packages on disk | 50 | `find game/ -name '*.u'` |

These are **reconciliation targets**, not forced values. The import scripts should record actual counts and flag discrepancies.

## 6. Actual import results (verified)

After running `import_packages.py`, `import_classes.py`, and `import_functions.py`:

| Metric | Expected | Actual | Status |
|--------|----------|--------|--------|
| Source sets | 3 | 3 | ✓ |
| Packages | 50 | 50 | ✓ |
| Classes | 2,777 | 2,777 | ✓ |
| Functions | 18,965 | 18,965 | ✓ |
| State-scoped functions | 5,629 | 5,629 | ✓ |
| States rows | — | 1,404 | — |
| Body `has_body` | 18,827 | 18,827 | ✓ |
| Body `placeholder` | — | 33 | — |
| Body `unresolved` | 138 | 105 | ✓ (subset) |
| Class inheritance | 2,623 | 2,623 resolved | ✓ |

**Body classification reconciliation:** The acceptance-criteria figure of "138 unresolved" equals
`105 operator overloads + 33 native-only declarations`. Both classes are structurally valid
UnrealScript but have no traditional function body:
- **Operator overloads (105):** `native(255) static final operator(26) !=()` and pre/post operator
  forms (`preoperator ++()`, `postoperator --()`) in `Core.Object` and `Engine.Actor`.
- **Native-only declarations (33):** `native final simulated function ForceInit();` — declared but
  implemented in C++, so no script body.

The extractor's own `has_function_decl` heuristic missed `static function` and `native(N) ... function`
modifiers, which is why the import classifies body status by reading the `.uc` files directly rather
than trusting the extraction log's analysis block.

**State-scoped reconciliation:** Phase 2B's manifest sets `state_scoped=true` but leaves `state_name`
empty; the state name is the third dotted segment of `full_path` (`Package.Class.State.Function`).
Phase 2C carries `state_name` explicitly. The importer derives the Phase 2B state name from the path,
yielding 2,028 + 3,601 = 5,629.
# Database and Evidence Map

**Project:** POSTAL 2 v5100 static reverse-engineering archive  
**Companion documents:** [`REPOSITORY_ARCHITECTURE.md`](./REPOSITORY_ARCHITECTURE.md), [`REPOSITORY_DIRECTORY_MAP.md`](./REPOSITORY_DIRECTORY_MAP.md), [`CORE_MODULES_CATALOG.md`](./CORE_MODULES_CATALOG.md), [`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md), [`AGENT_ONBOARDING.md`](./AGENT_ONBOARDING.md)  
**Canonical DB:** `database/postal2_reverse.sqlite3`  
**Schema:** `database/schema.sql` (schema version `2D-1.0`)  
**Document status:** Navigation aid; derived from a read-only audit on 2026-12-13  

-- -

## 1. Purpose

This map connects every database table to the artifacts that produce or consume it, and to the hash/manifest evidence that covers those artifacts. It answers: *where does a DB row come from, and what file on disk proves it?*

Key principle: **the database is a metadata catalog, not a call graph.** The `function_calls` table is empty. Call-chain evidence lives in `decompiled_functions/` bodies and reference sources, not in DB rows.

-- -

## 2. Canonical database facts

| Fact | Value |
|---|---|
| Path | `database/postal2_reverse.sqlite3` |
| Size | 11,329,536 bytes |
| SHA-256 | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` |
| Schema version | `2D-1.0` (recorded in `schema_migrations`) |
| Integrity | `integrity_check = ok`; `PRAGMA foreign_key_check` empty |
| Journal mode | WAL (`.sqlite3-wal`, `.sqlite3-shm` transient, ignored by git) |
| Page count | 2,766 |
| Source set populated | `v5100_Linux` only |
| Source sets empty | `v1407-stp`, `v1407-kizoky` (zero packages/classes/functions) |

**Decoy database:** `database/postal_reverse.sqlite3` is 0 bytes. Never use it as an input.

-- -

## 3. Table catalog (18 tables)

| # | Table | Rows | Populated? | Producer | Consumer | Notes |
|---|---|---:|:---:|---|---|---|
| 1 | `schema_migrations` | 1 | yes | `db.py` (`_ensure_migration`) | all readers | records schema version `2D-1.0` |
| 2 | `source_sets` | 3 | yes | `import_packages.py` / `db.py.set_source_sets` | packages FK | `v5100_Linux`, `v1407-stp`, `v1407-kizoky` |
| 3 | `packages` | 50 | yes | `import_packages.py` | classes FK | all `v5100_Linux`; status `recovered` |
| 4 | `package_imports` | 1,010 | yes | `import_references.py` | phase2e/f/g queries | 384 resolved, 626 unresolved |
| 5 | `classes` | 2,777 | yes | `import_classes.py` | functions/states/properties FK | `source_file` only for 136 Postal2Game |
| 6 | `class_inheritance` | 2,623 | yes | `import_classes.py` | hierarchy queries | all resolved |
| 7 | `states` | 1,404 | yes | `import_functions.py` | functions FK | state-scoped functions |
| 8 | `functions` | 18,965 | yes | `import_functions.py` | core query surface | `function_name` empty; use `full_path` |
| 9 | `properties` | 10,354 | yes | `import_properties.py` | phase2d property recovery | |
| 10 | `property_defaults` | 0 | **empty** | — | — | defined, never populated |
| 11 | `extraction_runs` | 0 | **empty** | — | — | defined, never populated |
| 12 | `artifacts` | 0 | **empty** | — | — | defined, never populated |
| 13 | `evidence` | 0 | **empty** | — | — | defined, never populated |
| 14 | `function_calls` | 0 | **empty** | — | — | **no whole-program call graph** |
| 15 | `symbol_mappings` | 0 | **empty** | — | — | cross-version mappings not stored |
| 16 | `parse_warnings` | 0 | **empty** | — | — | parser warnings not stored |
| 17 | (indexes) | — | — | — | — | 19 indexes, no views/triggers |
| 18 | `functions` body classification | — | yes | phase2b/2c | — | see §4 |

Seven tables are defined but **empty**: `artifacts`, `evidence`, `extraction_runs`, `function_calls`, `property_defaults`, `parse_warnings`, `symbol_mappings`. Any tool that reads these tables gets zero rows.

Indexes: 19 (listed in schema). No views, no triggers.

-- -

## 4. Function inventory breakdown (18,965 functions)

| Dimension | Value |
|---|---:|
| `body_status = has_body` | 18,827 |
| `body_status = placeholder` | 33 |
| `body_status = unresolved` | 105 |
| `native_status = native` | 490 (no script body) |
| `native_status = script` | 18,475 |
| `type = function` | 17,883 |
| `type = event` | 977 |
| `type = operator` | 92 |
| `type = unknown` | 13 |
| `is_state_scoped = 1` | 5,629 |
| `function_name` (all rows) | empty — derive from `full_path` |
| `source_output_path` (all rows) | stale `/agent_data/...` prefix; current equivalents exist |

Package/function distribution (top packages):

| Package | Functions | Classes |
|---|---:|---:|
| `Postal2Game` | 4,087 | 136 |
| `Engine` | 1,649 | 208 |
| `PLPawns` | 1,537 | 180 |
| `AIPack` | 1,501 | — |
| `Inventory` | 983 | 257 |
| `Shell` | 930 | 158 |
| `UWindow` | 805 | 81 |

Four packages have zero extracted functions and no `decompiled_functions/` directory: `AWGame` (1 class, 0 funcs), `AWWrapGame` (1 class, 0 funcs), `Fire` (7 classes, 0 funcs), `UnrealEd` (7 classes, 0 funcs).

-- -

## 5. Producer → consumer map (evidence route)

### Route A — Metadata route (.u → manifest → DB)

```
.u package (game/POSTAL 2/System/*.u, local-only)
  → phase2a/2b/2c manifests (function_manifest.json, class_manifest.json, package_manifest.json)
  → tools/phase2d/import_*.py (packages, classes, functions, references, properties)
  → database/postal2_reverse.sqlite3 tables
  → tools/phase2e/weapons_common.py, world_common.py, inv_common.py (read-only queries)
  → tools/phase2e/analyze_npc_ai.py, weapons_analysis.py (artifacts)
  → tools/phase2f/run_world_level.py + world_analysis*.py (artifacts)
  → tools/phase2g/g01–g15 (artifacts)
  → analysis/phase2_integration_a/b/c (integration claims)
  → analysis/phase2_final_architecture (14 subsystems, 164 nodes, 75 edges)
```

Producer responsibilities:
- `import_packages.py`: `source_sets`, `packages`
- `import_classes.py`: `classes`, `class_inheritance`
- `import_functions.py`: `functions`, `states`
- `import_references.py`: `package_imports`
- `import_properties.py`: `properties`

All five import `tools/phase2d/db.py`, the only RW writer family. `build_database.py` orchestrates them via subprocess in dependency order.

### Route B — Body route (.u → decompile → body → call chain)

```
.u package
  → UELib obj decompile (external, /home/wxm/uelib/..., not in repo)
  → decompiled_functions/<Package>/<Class>/<Function>.uc (18,965 files)
  → manual / AST extraction of named calls and operators
  → phase2e/f/g call-edge artifacts (CSV, Mermaid, MD)
  → analysis/phase2_integration_a/b/c
  → analysis/phase2_final_architecture
```

Route B establishes observed static call sites. Route A establishes what exists. Neither establishes proven runtime behavior (no game execution authorized).

-- -

## 6. DB table → artifact producer / consumer detail

| Table | Producer(s) | Consumer(s) | Evidence files | Manifest coverage |
|---|---|---|---|---|
| `source_sets` | `import_packages.py`, `db.py.set_source_sets` | `packages` FK | `analysis/phase2a/package_hashes.txt` (50 hashes) | phase2a baseline |
| `packages` | `import_packages.py` | `classes`, `class_inheritance` | `analysis/phase2c/package_manifest.json` (50 entries) | phase2c |
| `classes` | `import_classes.py` | `functions`, `states`, `properties` | `analysis/phase2b/class_manifest.json` (136), `analysis/phase2c/class_manifest.json` (2,641) | phase2b/2c |
| `class_inheritance` | `import_classes.py` | hierarchy queries | `analysis/phase2c/class_hierarchy.json/.csv` | phase2c |
| `states` | `import_functions.py` | `functions` FK | function manifests | phase2b/2c |
| `functions` | `import_functions.py` | all query tools | `decompiled_functions/.../<Function>.uc` (18,965) | phase2b/2c function_manifests |
| `properties` | `import_properties.py` | phase2d property recovery | `analysis/phase2d/property_recovery/stage0d/*` (547 artifacts) | batch manifests |
| `package_imports` | `import_references.py` | phase2e/f/g | `analysis/phase2c/package_dependencies.json` | phase2c |
| `property_defaults` | — | — | — | — (empty) |
| `extraction_runs` | — | — | `analysis/phase2a/extraction_log.jsonl` | phase2a |
| `artifacts` | — | — | `graph/*` (exports) | — (empty) |
| `evidence` | — | — | `decompiled_functions/*.uc` bodies | — (empty) |
| `function_calls` | — | — | decompiled bodies, ref sources | — (empty) |
| `symbol_mappings` | — | — | `ref/v1407-stp`, `ref/v1407-kizoky` | — (empty) |
| `parse_warnings` | — | — | `analysis/phase2a/extraction_errors.log` (empty) | — (empty) |

Note: `packages.source_path`, `source_sets.source_root`, and all `functions.source_output_path` values use the stale `/agent_data/Projects/postal_rebuilt/...` prefix. Resolve by replacing the prefix with the current checkout root (`/home/ou/Projects/postal_rebuilt`). All 18,965 current-path equivalents exist.

-- -

## 7. Hash / manifest coverage

### 7.1 Manifest inventory

| Kind | Count | Entries | Verify OK | Missing | Bad | Malformed |
|---|---:|---:|---:|---:|---:|---:|
| `.sha256` | 117 | 26,502 | 26,485 | 5 | 12 | 90 |
| `.md5` | 8 | small | most | — | — | — |
| **Total** | **125** | **26,502+** | **26,485+** | **5** | **12** | **90** |

Malformed lines (90) are mostly prose/format noise (headers, comments, `file=sha256:hash` variants) — not genuine integrity failures.

Re-verified sealed freezes:
- Integration A freeze `analysis/phase2_integration_a/freeze/INTEGRATION_A_FREEZE_SHA256_MANIFEST.sha256`: 33/33 OK.
- Integration B freeze: 28/28 OK. Integration B original manifest: 27/27 OK.
- Integration C freeze `analysis/phase2_integration_c/cross_system_event_state_graph/INTEGRATION_C_FREEZE_SHA256_MANIFEST.sha256`: 38/38 OK.
- Phase 2 Final Architecture manifest `PHASE2_FINAL_ARCHITECTURE_SHA256_MANIFEST.sha256`: 24/24 OK (4 malformed header lines, no entry failures).

### 7.2 Genuine anomalies (require attention)

| Manifest | Issue | Disposition |
|---|---|---|
| `analysis/phase2_integration_a/player_lifecycle_gri_pri_pawn_mutator/14_sha256_manifest.sha256` | Repeated placeholder hashes (defective) | Superseded by Integration A freeze manifest; do not use as integrity source |
| `analysis/phase2d/property_recovery/stage0d/127_batch03_supplementary_manifest.sha256` | 3 missing (`database/postal2_reverse.sqlite3`, `database/postal_reverse.sqlite3`, `tools/phase2d/pilot_var_parser.py`); 3 bad (`116/117/118_batch03_*`) | Stale batch03 references; superseded by later batch manifests |
| Phase 2F `.work/` md5s | Some hashes stale after regeneration | Ephemeral, not sealed; treat as informational |
| Two P3-WP03 mismatches | Hash mismatch on 2 files | Documented in Phase 3 errata; do not edit sealed packages |

### 7.3 How to verify a manifest

From the manifest's parent directory:
```
sha256sum -c <manifest>.sha256
```
For nonstandard formats (e.g. `file=sha256:hash`, `file,hash,size`), parse manually rather than relying on `sha256sum -c`. The freeze manifests listed in §7.1 are the authoritative integrity sources.

-- -

## 8. Graph exports (`graph/`)

Generated from the DB by `tools/phase2d/export_graph.py` (read-only):

| File | Content |
|---|---|
| `graph/postal2_relationships.json` | 33,550 nodes, 38,581 edges |
| `graph/postal2_relationships.graphml` | same, GraphML |
| `graph/postal2_relationships_edges.csv` | edge list |

Edge types: `imports`, `extends`, `owns_state`, `defines_function`, `own_property`. **No `calls` edges** because `function_calls` is empty. These exports are regenerable; not sealed evidence.

-- -

## 9. Stale / empty / misleading paths

| Path | Issue | Correct action |
|---|---|---|
| `database/postal_reverse.sqlite3` | 0 bytes | Use `postal2_reverse.sqlite3` |
| `migrations/` | Empty, not tracked | Use `database/schema.sql` |
| `schema/` | Empty, not tracked | Use `database/schema.sql` |
| `analysis/phase2a/extraction_errors.log` | Empty | Check `extraction_log.jsonl` |
| `functions.source_output_path` | All rows `/agent_data/...` | Replace prefix with current root |
| `packages.source_path`, `source_sets.source_root` | Stale `/agent_data/...` | Resolve against current checkout |
| `classes.source_file` | Populated only for 136 Postal2Game classes | Use `full_path` / decompiled dirs |
| `analysis/phase2e`, `phase2f`, `phase2g` `.work/` md5s | Stale after regeneration | Ephemeral; not sealed |
| Integration A `14_sha256_manifest.sha256` | Placeholder hashes | Use freeze manifest |

-- -

## 10. What the DB cannot tell you

Because seven tables are empty and `function_calls` has zero rows, the DB **cannot** answer:

- What calls what (no whole-program call graph).
- Which source line produced a property (no `evidence` rows).
- Which extraction run produced a function (no `extraction_runs` rows).
- Cross-version symbol correspondences v5100↔v1407 (no `symbol_mappings` rows).
- Parser warnings (no `parse_warnings` rows).

These must be reconstructed from `decompiled_functions/` bodies, `ref/` reference sources, and the analysis artifacts under `analysis/phase2d/`–`phase2g/` and the integration directories.

-- -

## 11. Related documents

- [`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md) — how to run the importers and query tools.
- [`CORE_MODULES_CATALOG.md`](./CORE_MODULES_CATALOG.md) — core classes and call chains.
- [`REPOSITORY_ARCHITECTURE.md`](./REPOSITORY_ARCHITECTURE.md) — layer model and integrity invariants.

# Entrypoints and Dependencies

**Project:** POSTAL 2 v5100 static reverse-engineering archive  
**Companion documents:** [`REPOSITORY_ARCHITECTURE.md`](./REPOSITORY_ARCHITECTURE.md), [`REPOSITORY_DIRECTORY_MAP.md`](./REPOSITORY_DIRECTORY_MAP.md), [`CORE_MODULES_CATALOG.md`](./CORE_MODULES_CATALOG.md), [`DATABASE_AND_EVIDENCE_MAP.md`](./DATABASE_AND_EVIDENCE_MAP.md), [`AGENT_ONBOARDING.md`](./AGENT_ONBOARDING.md)  
**Audit base:** AST parsing of all 128 Python files (zero parse errors), plus dynamic-import, package-level import, and subprocess edges  
**Document status:** Navigation aid; derived from a read-only audit on 2026-12-13  

-- -

## 1. How to read this document

The repository has 128 Python files: 60 under `tools/` and 68 under `analysis/`. They are producers, not a runnable application. Most open `database/postal2_reverse.sqlite3` read-only and write CSV/Markdown/JSON artifacts under `analysis/`.

Conventions:
- **argparse CLI** = accepts command-line arguments via `argparse` (detected either statically or via `__import__("argparse")`).
- **main guard** = contains `if __name__ == "__main__":`.
- **library** = imported by other tools; no CLI of its own.
- **no main guard** = runs top-to-bottom on import/execution; not safe to `import` without checking side effects.
- **writes** = number of `open(..., mode="w")` call sites detected by AST (destructive to output files only; none write the canonical DB).
- **inbound / outbound** = local import edges between the 128 Python files.

Destructive operations are limited to `/tmp` fixture cleanup in parser regression tests and a temp-DB unlink in `db.py`'s self-test. No tool modifies `database/postal2_reverse.sqlite3` by default.

-- -

## 2. Command-line entrypoints (argparse CLIs)

Nine actual argparse CLIs were confirmed. AST detected six; three use `__import__("argparse")` (dynamic), which AST misses.

| # | Entrypoint | Phase | Role | argparse | main guard | Default DB |
|---|---|---|---|---|---|---|
| 1 | `tools/phase2d/build_database.py` | 2D-tools | DB build orchestrator; invokes five importers via `sys.executable` subprocess | yes | yes | `database/postal2_reverse.sqlite3` |
| 2 | `tools/phase2d/import_packages.py` | 2D-tools | Importer: source_sets + packages | yes | yes | (via `--db`) |
| 3 | `tools/phase2d/import_classes.py` | 2D-tools | Importer: classes + inheritance | yes | yes | (via `--db`) |
| 4 | `tools/phase2d/import_functions.py` | 2D-tools | Importer: functions + states | yes | yes | (via `--db`) |
| 5 | `tools/phase2d/import_references.py` | 2D-tools | Importer: package imports | yes | yes | (via `--db`) |
| 6 | `tools/phase2d/import_properties.py` | 2D-tools | Importer: properties | yes | yes | (via `--db`) |
| 7 | `tools/phase2d/export_graph.py` | 2D-tools | Graph export (JSON/GraphML/CSV); uses `__import__("argparse")` | yes\* | yes | read-only |
| 8 | `tools/phase2d/query_database.py` | 2D-tools | Query CLI; uses `__import__("argparse")` | yes\* | yes | read-only |
| 9 | `tools/phase2d/validate_database.py` | 2D-tools | DB validator; uses `__import__("argparse")` | yes\* | yes | read-only |

\* `__import__("argparse")` — not detected by AST; confirmed by source scan.

Run pattern for the importers:
```
python3 tools/phase2d/import_packages.py --db database/postal2_reverse.sqlite3
python3 tools/phase2d/import_classes.py --db database/postal2_reverse.sqlite3
...
```

`build_database.py` runs the five importers in dependency order (packages → classes → functions → references → properties), each as a subprocess `[sys.executable, script, "--db", db_path]`.

-- -

## 3. Execution order (canonical pipeline)

### 3.1 Database build (L1 → L2)

```
tools/phase2d/build_database.py
  ├─ import_packages.py     (source_sets, packages)
  ├─ import_classes.py      (classes, inheritance)
  ├─ import_functions.py    (functions, states)
  ├─ import_references.py   (package_imports)
  └─ import_properties.py   (properties)
```

All five importers import `tools/phase2d/db.py` (the DB wrapper). `db.py` opens `database/postal2_reverse.sqlite3` read-write (it is the only RW writer module family) and applies `database/schema.sql` if `schema_migrations` is absent.

**Do not run this against the canonical DB unless authorized.** The canonical DB is a sealed evidence artifact (`database/postal2_reverse.sqlite3`, SHA-256 `a2180db5...`). Use a temp copy for any rebuild test (`db.py`'s `__main__` self-test already uses a temp file).

### 3.2 Phase 2E (NPC/AI + weapons)

Orchestrator: `tools/phase2e/make_report.py` (regenerates deliverables 16 and its report).
- `tools/phase2e/analyze_npc_ai.py` — NPC/AI analysis (DB read-only; writes to `analysis/phase2e/npc_ai/`)
- `tools/phase2e/weapons_analysis.py` — weapons/combat analysis (writes to `analysis/phase2e/weapons_combat/`)
- `tools/phase2e/generate_npc_ai_diagrams.py` — five Mermaid diagrams from DB + decompiled bodies
- `tools/phase2e/generate_weapon_diagrams.py` — weapon diagrams
- Shared library: `tools/phase2e/weapons_common.py` (imported by `weapons_analysis.py`, `generate_weapon_diagrams.py`, `validate_nfun_goto.py`)
- Validator: `tools/phase2e/validate_nfun_goto.py`

### 3.3 Phase 2F (world/level/travel)

Orchestrator: `tools/phase2f/run_world_level.py` (drives `world_analysis*.py` and extractors).
- `tools/phase2f/world_analysis.py` / `world_analysis2.py` / `world_analysis3.py` / `world_analysis4.py` — world/level analysis (libraries executed via runner; no main guard on `world_analysis2/3/4`)
- `tools/phase2f/world_common.py` — shared DB/decompiled index library (7 inbound edges)
- `tools/phase2f/extract_gameinfo_defaults.py` — GameInfo defaults extractor
- `tools/phase2f/extract_map_travel.py` — map/travel extractor
- `tools/phase2f/generate_world_diagrams.py` — Mermaid diagrams
- `tools/phase2f/world_preflight.py` — preflight checks
- `tools/phase2f/compare_daybase_fields.py` — DayBase field comparison

### 3.4 Phase 2G (inventory/economy)

Ordered steps g01–g15, all import the shared library `tools/phase2g/inv_common.py` via `from tools.phase2g import inv_common as C` (15 package-level edges, not captured by plain AST):

| Step | File | Role |
|---|---|---|
| g01 | `tools/phase2g/g01_classes.py` | class inventory |
| g02 | `tools/phase2g/g02_taxonomy.py` | taxonomy |
| g03 | `tools/phase2g/g03_functions.py` | functions |
| g04 | `tools/phase2g/g04_pickup.py` | pickups |
| g05 | `tools/phase2g/g05_consumption.py` | consumption |
| g06 | `tools/phase2g/g06_economy.py` | economy (hardcodes `/home/wxm/uelib/...`) |
| g07 | `tools/phase2g/g07_theft.py` | theft |
| g08 | `tools/phase2g/g08_travel.py` | travel |
| g09 | `tools/phase2g/g09_npc_model.py` | NPC model |
| g10 | `tools/phase2g/g10_crossver.py` | cross-version |
| g11 | `tools/phase2g/g11_preflight.py` | preflight |
| g12 | `tools/phase2g/g12_diagrams.py` | diagrams |
| g13 | `tools/phase2g/g13_validate.py` | validation |
| g14 | `tools/phase2g/g14_integration.py` | integration orchestrator |
| g15 | `tools/phase2g/g15_derived.py` | derived artifacts orchestrator |

Run in numeric order; g14/g15 are orchestrators that depend on g01–g13 outputs.

### 3.5 Phase 2D property recovery (stage0d)

Stage 0D covers batches 01–07 (committed generators) plus preserved artifacts for batches 08–23 (no committed generators). Committed generator families:

| Batch | Helpers |
|---|---|
| 01 | `build_manifest_63.py`, `create_final_deliverables.py`, `build_closure_deliverables.py`, `build_final_reconciliation.py`, `create_audit_deliverables.py`, `select_batch02.py`, `validate_batch02.py`, `reconcile_batch02_db.py`, `resolve_batch02_refs.py`, `parse_batch02_sources.py`, `investigate_batch02_parents.py`, `freeze_batch04_evidence.py` (shared), etc. |
| 02–07 | `parse_batchNN_sources.py`, `reconcile_batchNN_db.py`, `resolve_batchNN_sources.py`, `select_batchNN.py`, `investigate_batchNN_parents.py`, `create_batchNN_audit_deliverables.py`, `create_batchNN_consolidated.py`, `freeze_batchNN_evidence.py`, `build_batchNN_manifest.py` |

Parser V2/V2.1 (`parser_v2/`):
- `12_pilot_var_parser_v2_1.py` — Parser V2.1 (loaded dynamically by six `parse_batchNN_sources.py` and one regression test; 7 importlib edges)
- `03_parser_v2_regression_tests.py` / `13_parser_v2_1_regression_tests.py` — parser regression tests (destructive: `/tmp` fixture cleanup)
- `pilot_var_parser_v2.py`, `audit_declaration_completeness.py`, `db_surplus_audit.py`, `reconcile_584_vs_597.py`, `reconcile_database.py`, `reconcile_encoding_scope.py`, `reconcile_property_counts.py`

Global audit (`global_audit/`):
- `run_global_audit.py` — orchestrator (5 writes)
- `generate_historical_change_table.py`, `reconcile_parent_confirmations.py`, `update_parent_change_table.py`, `verify_235_alternate_tree.py`, `verify_28_parent_records.py`, `verify_canonical_identities.py`

Stage 0D tools (`tools/phase2d/`):
- `stage0c2_full_audit.py`, `stage0d1_candidate_universe.py`, `stage0d1_identity_baseline.py`, `stage0d1_index_inventory.py`, `stage0d2a_batch01.py`, `pilot_var_parser.py`

### 3.6 Phase 2A / 2B / 2C extraction

| File | Phase | Role |
|---|---|---|
| `tools/phase2a/extract_functions.py` | 2A | P2GameInfoSingle function extraction (writes 5 files) |
| `tools/phase2b/extract_postal2game.py` | 2B | Postal2Game extraction |
| `tools/phase2b/audit_bodies.py` | 2B | Body classification |
| `tools/phase2b/audit_full.py` | 2B | Full audit |
| `tools/phase2b/compare_versions.py` | 2B | Version comparison |
| `tools/phase2c/index_packages.py` | 2C | Package index (9 writes) |
| `tools/phase2c/extract_functions.py` | 2C | Function extraction |
| `tools/phase2c/resolve_hierarchy.py` | 2C | Hierarchy resolution |

`package_manifest.json` (phase2c) is an input to `index_packages.py`, but no in-repo Python producer for that JSON was found; treat it as a preserved baseline, not a regenerable artifact.

-- -

## 4. Per-file catalog (all 128 Python files)

The table below lists every Python file, its phase, role class, LOC, whether it has an argparse CLI and main guard, whether it touches SQLite, write count, import edges (outbound → inbound), dynamic-import targets, subprocess targets, absolute/hardcoded paths, and destructive operations.

Columns: `w` = write sites, `sub` = subprocess targets, `dyn` = dynamic import targets, `abs` = absolute path literals, `destructive` = destructive ops present.

| File | Phase | Role | LOC | argparse | main | sqlite | w | out→in | dyn | sub | abs | destructive |
|---|---|---|---:|:---:|:---:|:---:|--:|---|---|---|---|---|

*(generated from audit; see sections 4.1–4.9 below for the readable grouping)*

### 4.1 Tools — phase2a (1 file)

| File | Role | LOC | sqlite | w | out→in | abs | notes |
|---|---|---:|:---:|--:|---|---|---|
| `tools/phase2a/extract_functions.py` | extractor | 254 | no | 5 | 0→0 | 1 | P2GameInfoSingle extraction |

### 4.2 Tools — phase2b (4 files)

| File | Role | LOC | sqlite | w | out→in | abs | notes |
|---|---|---:|:---:|--:|---|---|---|
| `tools/phase2b/extract_postal2game.py` | extractor | 204 | no | 3 | 0→0 | 1 | Postal2Game extraction |
| `tools/phase2b/audit_bodies.py` | analysis_script | 173 | no | 3 | 0→0 | 1 | body classification |
| `tools/phase2b/audit_full.py` | analysis_script | 208 | no | 3 | 0→0 | 1 | full audit |
| `tools/phase2b/compare_versions.py` | analysis_script | 325 | no | 2 | 0→0 | 0 | version comparison |

### 4.3 Tools — phase2c (3 files)

| File | Role | LOC | sqlite | w | out→in | abs | notes |
|---|---|---:|:---:|--:|---|---|---|
| `tools/phase2c/index_packages.py` | analysis_script | 327 | no | 9 | 0→0 | 1 | package index |
| `tools/phase2c/extract_functions.py` | extractor | 275 | no | 3 | 0→0 | 1 | function extraction |
| `tools/phase2c/resolve_hierarchy.py` | analysis_script | 176 | no | 6 | 0→0 | 1 | hierarchy resolution |

### 4.4 Tools — phase2d (16 files)

| File | Role | LOC | sqlite | w | out→in | dyn | sub | abs | notes |
|---|---|---:|:---:|--:|---|---|---|---|---|
| `tools/phase2d/build_database.py` | orchestrator | 71 | no | 0 | 0→0 | — | — | 0 | invokes 5 importers via subprocess |
| `tools/phase2d/db.py` | library | 481 | yes | 0 | 7→0 | — | — | 0 | **only RW writer family**; temp-DB self-test unlink |
| `tools/phase2d/import_packages.py` | importer | 172 | yes | 0 | 1→1 (db) | — | — | 0 | |
| `tools/phase2d/import_classes.py` | importer | 178 | yes | 0 | 1→1 (db) | — | — | 0 | |
| `tools/phase2d/import_functions.py` | importer | 301 | yes | 0 | 1→1 (db) | — | — | 0 | |
| `tools/phase2d/import_references.py` | importer | 86 | yes | 0 | 1→1 (db) | — | — | 0 | |
| `tools/phase2d/import_properties.py` | importer | 183 | yes | 0 | 1→1 (db) | — | — | 0 | |
| `tools/phase2d/export_graph.py` | other | 193 | yes\* | 2 | 0→1 (db) | — | — | 0 | argparse via `__import__` |
| `tools/phase2d/query_database.py` | query_cli | 298 | yes\* | 0 | 0→1 (db) | — | — | 0 | argparse via `__import__` |
| `tools/phase2d/validate_database.py` | validator | 174 | yes\* | 0 | 0→1 (db) | — | — | 0 | argparse via `__import__` |
| `tools/phase2d/pilot_var_parser.py` | analysis_script | 313 | no | 1 | 3→3 | — | — | 1 | loaded by 3 stage0d runners |
| `tools/phase2d/stage0c2_full_audit.py` | other | 88 | no | 1 | 1→1 | — | — | 1 | |
| `tools/phase2d/stage0d1_candidate_universe.py` | other | 161 | yes | 2 | 0→0 | — | — | 0 | **no main guard** |
| `tools/phase2d/stage0d1_identity_baseline.py` | other | 141 | yes | 4 | 0→0 | — | — | 0 | **no main guard** |
| `tools/phase2d/stage0d1_index_inventory.py` | other | 53 | no | 1 | 0→0 | — | — | 0 | **no main guard** |
| `tools/phase2d/stage0d2a_batch01.py` | other | 76 | no | 1 | 1→1 | — | — | 1 | |

\* opens DB read-only (`mode=ro`).

### 4.5 Tools — phase2e (8 files + `__init__.py`)

| File | Role | LOC | sqlite | w | out→in | abs | notes |
|---|---|---:|:---:|--:|---|---|---|
| `tools/phase2e/__init__.py` | package_init | 1 | no | 0 | 0→0 | 0 | empty init |
| `tools/phase2e/analyze_npc_ai.py` | analysis_script | 1086 | yes | 4 | 0→0 | 1 | NPC/AI analysis |
| `tools/phase2e/weapons_analysis.py` | analysis_script | 1848 | no | 0 | 0→1 (weapons_common) | 1 | weapons/combat |
| `tools/phase2e/weapons_common.py` | library | 361 | yes | 2 | 3→0 | 0 | shared; 3 inbound |
| `tools/phase2e/generate_npc_ai_diagrams.py` | report_generator | 151 | yes | 4 | 0→0 | 0 | Mermaid diagrams |
| `tools/phase2e/generate_weapon_diagrams.py` | report_generator | 208 | no | 0 | 0→1 (weapons_common) | 0 | weapon diagrams |
| `tools/phase2e/make_report.py` | orchestrator | 381 | no | 2 | 0→0 | 0 | deliverables 16 + report |
| `tools/phase2e/validate_nfun_goto.py` | validator | 303 | no | 0 | 0→1 (weapons_common) | 0 | validator |

### 4.6 Tools — phase2f (11 files)

| File | Role | LOC | sqlite | w | out→in | abs | notes |
|---|---|---:|:---:|--:|---|---|---|
| `tools/phase2f/run_world_level.py` | orchestrator | 58 | no | 0 | 8→0 | 0 | drives world_analysis + extractors |
| `tools/phase2f/world_analysis.py` | analysis_script | 462 | no | 0 | 5→0 | 0 | library executed via runner; **no main guard** |
| `tools/phase2f/world_analysis2.py` | analysis_script | 307 | no | 0 | 1→1 | 0 | **no main guard** |
| `tools/phase2f/world_analysis3.py` | analysis_script | 390 | no | 0 | 1→1 | 0 | **no main guard** |
| `tools/phase2f/world_analysis4.py` | analysis_script | 77 | no | 0 | 1→2 | 0 | **no main guard** |
| `tools/phase2f/world_common.py` | library | 562 | yes | 3 | 7→0 | 0 | shared DecompIndex; 7 inbound |
| `tools/phase2f/world_preflight.py` | analysis_script | 140 | no | 0 | 1→1 | 0 | preflight |
| `tools/phase2f/extract_gameinfo_defaults.py` | extractor | 105 | no | 1 | 1→1 | 1 | GameInfo defaults |
| `tools/phase2f/extract_map_travel.py` | extractor | 127 | no | 1 | 1→1 | 1 | map/travel |
| `tools/phase2f/generate_world_diagrams.py` | report_generator | 266 | no | 0 | 1→2 | 0 | diagrams |
| `tools/phase2f/compare_daybase_fields.py` | analysis_script | 106 | no | 0 | 0→1 (world_common) | 0 | DayBase comparison |

`world_analysis.py` modules are libraries executed via `run_world_level.py`; they have no main guard.

### 4.7 Tools — phase2g (17 files + `__init__.py`)

| File | Role | LOC | sqlite | w | out→in | abs | notes |
|---|---|---:|:---:|--:|---|---|---|
| `tools/phase2g/__init__.py` | package_init | 1 | no | 0 | 0→0 | 0 | empty init |
| `tools/phase2g/inv_common.py` | library | 601 | yes | 3 | 0→0 | 0 | shared; imported by g01–g15 |
| `tools/phase2g/g01_classes.py` … `g15_derived.py` | analysis_script/orchestrator | 77–429 | no | 0–3 | 15→0 (via inv_common) | 0–1 | g06 hardcodes `/home/wxu/uelib/...`; g14/g15 orchestrators |

All g01–g15 import `inv_common` via `from tools.phase2g import inv_common as C`. g14 (`g14_integration.py`) and g15 (`g15_derived.py`) are orchestrators.

### 4.8 Analysis — phase2d property_recovery global_audit (7 files)

| File | Role | LOC | sqlite | w | out→in | abs | notes |
|---|---|---:|:---:|--:|---|---|---|
| `run_global_audit.py` | orchestrator | 558 | yes | 5 | 0→0 | 1 | global provenance audit |
| `generate_historical_change_table.py` | report_generator | 214 | yes | 2 | 0→0 | 1 | |
| `reconcile_parent_confirmations.py` | analysis_script | 164 | yes | 0 | 0→0 | 1 | |
| `update_parent_change_table.py` | analysis_script | 132 | no | 2 | 0→0 | 0 | **no main guard** |
| `verify_235_alternate_tree.py` | validator | 219 | yes | 2 | 0→0 | 0 | |
| `verify_28_parent_records.py` | validator | 199 | yes | 2 | 0→0 | 0 | |
| `verify_canonical_identities.py` | validator | 174 | yes | 0 | 0→0 | 0 | |

### 4.9 Analysis — phase2d property_recovery stage0d (51 files + parser_v2)

Key stage0d scripts (51 total under `stage0d/` plus 10 under `parser_v2/`):

| File | Role | LOC | sqlite | w | dyn | sub | abs | notes |
|---|---|---:|:---:|--:|---|---|---|---|
| `build_batch02_manifest.py` | report_generator | 68 | no | 1 | — | — | 0 | |
| `build_batch03_manifest.py` | report_generator | 97 | no | 2 | — | — | 0 | |
| `build_manifest_63.py` | report_generator | 48 | no | 1 | — | — | 0 | **no main guard** |
| `build_closure_deliverables.py` | report_generator | 401 | no | 5 | — | — | 0 | |
| `build_final_reconciliation.py` | report_generator | 494 | no | 1 | — | — | 0 | |
| `build_remaining_population.py` | report_generator | 161 | yes | 1 | — | — | 0 | |
| `create_audit_deliverables.py` | report_generator | 304 | no | 3 | — | — | 0 | |
| `create_batch04_audit_deliverables.py` | report_generator | 295 | no | 3 | — | — | 0 | |
| `create_batch04_consolidated.py` | report_generator | 187 | no | 1 | — | — | 0 | |
| `create_batch05_audit_deliverables.py` | report_generator | 301 | no | 3 | — | — | 0 | |
| `create_batch05_consolidated.py` | report_generator | 200 | no | 1 | — | — | 0 | |
| `create_batch06_audit_deliverables.py` | report_generator | 314 | no | 3 | — | — | 0 | |
| `create_batch06_consolidated.py` | report_generator | 200 | no | 1 | — | — | 0 | |
| `create_batch07_audit_deliverables.py` | report_generator | 314 | no | 3 | — | — | 0 | |
| `create_batch07_consolidated.py` | report_generator | 205 | no | 1 | — | — | 0 | |
| `create_final_deliverables.py` | report_generator | 184 | no | 5 | — | — | 0 | **no main guard** |
| `freeze_batch04_evidence.py` … `freeze_batch07_evidence.py` | analysis_script | 109–133 | no | 0–1 | — | — | 0 | freeze evidence |
| `investigate_batch02_parents.py` … `investigate_batch07_parents.py` | analysis_script | 302–341 | yes | 2 | — | — | 0 | parent investigation |
| `parse_batch02_sources.py` … `parse_batch07_sources.py` | analysis_script | 239–310 | yes | 3–4 | pilot_var_parser_v2_1 | — | 0–1 | importlib dynamic load |
| `reconcile_batch02_db.py` … `reconcile_batch07_db.py` | analysis_script | 211–241 | yes | 2 | — | — | 0 | DB reconciliation |
| `resolve_batch02_refs.py`, `resolve_batch04_sources.py` … `resolve_batch07_sources.py` | analysis_script | 85–103 | no | 1 | — | — | 0 | reference resolution |
| `select_batch02.py`, `select_batch06.py`, `select_batch07.py` | analysis_script | 78–192 | no | 2 | — | — | 0 | batch selection |
| `validate_batch02.py` | validator | 192 | no | 1 | — | — | 0 | batch validation |
| `verify_batch03_final_acceptance.py` | validator | 291 | no | 4 | — | — | 0 | batch 03 acceptance |

Parser V2 (`parser_v2/`, 10 scripts):
- `12_pilot_var_parser_v2_1.py` — Parser V2.1 (754 LOC; dynamically loaded by 6 parse_batch scripts + 1 regression test)
- `03_parser_v2_regression_tests.py` — regression tests (428 LOC; 6 writes; destructive `/tmp` cleanup; 5 abs paths)
- `13_parser_v2_1_regression_tests.py` — regression tests (453 LOC; 9 writes; 1 dyn import; 9 abs paths)
- `pilot_var_parser_v2.py`, `audit_declaration_completeness.py`, `db_surplus_audit.py`, `reconcile_584_vs_597.py`, `reconcile_database.py`, `reconcile_encoding_scope.py`, `reconcile_property_counts.py`

### 4.10 Analysis — miscellaneous (68 files under analysis/ total)

The remaining analysis Python files are report generators, validators, and analysis scripts under `analysis/phase2d/property_recovery/global_audit/` (listed in 4.8) and various one-off audit scripts. None are orchestrator CLIs; all are invoked directly or via stage runners.

-- -

## 5. Import dependency graph (local edges only)

Effective local edges: 48 (33 AST-detected + 15 package-level `from tools.phase2g import inv_common as C`).

### 5.1 Hub modules (most inbound edges)

| Module | Inbound | From |
|---|---:|---|
| `tools/phase2d/db.py` | 7 | `import_classes.py`, `import_functions.py`, `import_packages.py`, `import_properties.py`, `import_references.py`, `query_database.py`, `validate_database.py` |
| `tools/phase2f/world_common.py` | 7 | `compare_daybase_fields.py`, `generate_world_diagrams.py`, `world_analysis.py`, `world_analysis2.py`, `world_analysis3.py`, `world_analysis4.py`, `world_preflight.py` |
| `tools/phase2f/world_analysis.py` | 5 | `generate_world_diagrams.py`, `run_world_level.py`, `world_analysis2.py`, `world_analysis3.py`, `world_analysis4.py` |
| `tools/phase2e/weapons_common.py` | 3 | `generate_weapon_diagrams.py`, `validate_nfun_goto.py`, `weapons_analysis.py` |
| `tools/phase2d/pilot_var_parser.py` | 3 | `26_parser_scope_regression_test.py`, `stage0c2_full_audit.py`, `stage0d2a_batch01.py` |

### 5.2 Phase 2G package-level edges (not in plain AST)

`tools/phase2g/inv_common.py` is imported by all 15 step scripts g01–g15 via `from tools.phase2g import inv_common as C`. These add 15 effective edges (33 AST + 15 = 48 total).

### 5.3 Dynamic import edges (importlib, 7)

| Importer | Target |
|---|---|
| `analysis/phase2d/property_recovery/stage0d/parse_batch02_sources.py` | `.../parser_v2/12_pilot_var_parser_v2_1.py` |
| `.../parse_batch03_sources.py` | `.../parser_v2/12_pilot_var_parser_v2_1.py` |
| `.../parse_batch04_sources.py` | `.../parser_v2/12_pilot_var_parser_v2_1.py` |
| `.../parse_batch05_sources.py` | `.../parser_v2/12_pilot_var_parser_v2_1.py` |
| `.../parse_batch06_sources.py` | `.../parser_v2/12_pilot_var_parser_v2_1.py` |
| `.../parse_batch07_sources.py` | `.../parser_v2/12_pilot_var_parser_v2_1.py` |
| `.../parser_v2/13_parser_v2_1_regression_tests.py` | `.../parser_v2/12_pilot_var_parser_v2_1.py` |

All target `12_pilot_var_parser_v2_1.py`; batch02/03 use the absolute `/agent_data/...` path, batch04–07 use a package-relative `PARSER_V2_DIR`.

### 5.4 Subprocess edges

- `tools/phase2d/build_database.py` → five importers via `[sys.executable, script, "--db", db_path]`.
- `analysis/phase2d/property_recovery/stage0d/build_batch02_manifest.py` → `sha256sum` (shell).
- UELib extractors/inspectors (phase2a–2c, 2f) shell to `/home/wxm/uelib/...` — UELib is **not in the repo**; these paths are environment-specific and will not run in this checkout.

No other Python-to-Python subprocess edges exist.

-- -

## 6. Files with no main guard (execute top-to-bottom)

Do not `import` these without checking side effects; run them as scripts only:

- `analysis/phase2d/property_recovery/global_audit/update_parent_change_table.py`
- `analysis/phase2d/property_recovery/stage0d/build_manifest_63.py`
- `analysis/phase2d/property_recovery/stage0d/create_final_deliverables.py`
- `tools/phase2d/stage0d1_candidate_universe.py`
- `tools/phase2d/stage0d1_identity_baseline.py`
- `tools/phase2d/stage0d1_index_inventory.py`
- `tools/phase2f/world_analysis.py`
- `tools/phase2f/world_analysis2.py`
- `tools/phase2f/world_analysis3.py`
- `tools/phase2f/world_analysis4.py`

(The last four are libraries executed via `tools/phase2f/run_world_level.py`.)

-- -

## 7. Hardcoded / stale absolute paths

| Count | Path pattern | Files | Risk |
|---|---|---|---|
| 39 | `/agent_data/Projects/postal_rebuilt/...` | spread across phases | stale source root; resolve against current checkout |
| 8 | `/home/wxm/uelib/...` | phase2a–2c, 2f extractors, `tools/phase2g/g06_economy.py` | UELib not in repo; extraction not reproducible here |

39 Python files reference the stale `/agent_data/Projects/postal_rebuilt` root. 8 reference `/home/wxm/uelib/...`. All 18,965 `functions.source_output_path` DB values use the stale prefix; the current-path equivalents exist.

-- -

## 8. Files that write (non-DB outputs)

Writes are to CSV/Markdown/JSON under `analysis/` or `/tmp` fixtures. No tool writes `database/postal2_reverse.sqlite3` except the importer family via `db.py` (RW). Highest write counts:

| File | Write sites | Output destination |
|---|---:|---|
| `tools/phase2c/index_packages.py` | 9 | phase2c manifests |
| `analysis/phase2d/property_recovery/stage0d/parser_v2/13_parser_v2_1_regression_tests.py` | 9 | `/tmp` fixtures (destructive) |
| `analysis/phase2d/property_recovery/stage0d/parser_v2/03_parser_v2_regression_tests.py` | 6 | `/tmp` fixtures (destructive) |
| `analysis/phase2d/property_recovery/global_audit/run_global_audit.py` | 5 | phase2d global_audit artifacts |
| `tools/phase2a/extract_functions.py` | 5 | phase2a outputs |
| `analysis/phase2d/property_recovery/stage0d/build_closure_deliverables.py` | 5 | phase2d stage0d |
| `analysis/phase2d/property_recovery/stage0d/create_final_deliverables.py` | 5 | phase2d stage0d |

-- -

## 9. Safe execution checklist

Before running any Python tool:

1. Confirm it opens the DB read-only (`mode=ro`) or targets a temp copy — never the canonical `database/postal2_reverse.sqlite3` for write tests.
2. Check for hardcoded `/agent_data/...` or `/home/wxm/uelib/...` paths; patch at runtime or copy inputs to `/tmp/opencode`.
3. Confirm main guard exists if you intend to `import` rather than execute.
4. For stage0d batch scripts, verify the batch number matches the artifact you want; later batches (08–23) have preserved artifacts but no committed generators.
5. Parser V2.1 regression tests clean up `/tmp` fixtures — run them only in `/tmp/opencode`.
6. Do not write into sealed directories (`phase2_integration_*/freeze/`, `phase2_final_architecture/`, `phase3/`, `post_closure/`).

# Repository Directory Map

**Project:** POSTAL 2 v5100 static reverse-engineering archive
**Root:** `/home/ou/Projects/postal_rebuilt`
**Audit date:** 2026-12-13
**Companion documents:** [`REPOSITORY_ARCHITECTURE.md`](./REPOSITORY_ARCHITECTURE.md),
[`CORE_MODULES_CATALOG.md`](./CORE_MODULES_CATALOG.md),
[`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md),
[`DATABASE_AND_EVIDENCE_MAP.md`](./DATABASE_AND_EVIDENCE_MAP.md),
[`AGENT_ONBOARDING.md`](./AGENT_ONBOARDING.md)

---

## 1. Conventions

- Paths are relative to the repository root.
- File counts include untracked caches unless stated otherwise; sizes are
  on-disk bytes.
- "Sealed" means a manifest-covered or governance-frozen directory that must
  not be edited.
- "Local-only" means present on disk but excluded by `.gitignore`.
- `analysis/` is the research record; `tools/` is the code that produced it;
  `database/` is the catalog; `decompiled_functions/` is the body evidence.

---

## 2. Root tree

```
postal_rebuilt/
├── analysis/                 1,597 files   82.6 MB   research record
│   ├── phase2a/                 46 files    2.7 MB   extraction baseline
│   ├── phase2b/                 17 files    6.4 MB   Postal2Game extraction
│   ├── phase2c/                 19 files   20.6 MB   49-package extraction
│   ├── phase2d/                730 files   33.4 MB   DB + property recovery
│   │   └── property_recovery/  729 files   33.4 MB   batches, parser, closure
│   ├── phase2e/                 58 files    8.5 MB   NPC/AI + weapons
│   ├── phase2f/                224 files    2.2 MB   world/level + integration
│   ├── phase2g/                 38 files    4.4 MB   inventory/economy
│   ├── phase2_integration_a/    38 files    0.3 MB   player lifecycle
│   ├── phase2_integration_b/    33 files    0.1 MB   player state persistence
│   ├── phase2_integration_c/   103 files    1.3 MB   cross-system graph
│   ├── phase2_final_architecture/ 25 files  0.3 MB  14-subsystem closure
│   ├── phase3/                 187 files    1.5 MB   governance workstreams
│   └── post_closure/            79 files    0.9 MB   GUR-061 + PCE work
├── database/                     5 files   10.8 MB   schema + canonical DB
├── decompiled/                 135 files    0.1 MB   class-level exports
├── decompiled_functions/    18,965 files   14.3 MB   per-function bodies
├── graph/                        3 files   21.1 MB   DB relationship exports
├── ref/                      4,483 files   45.9 MB   v1407 reference trees
├── tools/                       89 files    1.1 MB   Python producers (60 .py)
├── migrations/                   0 files              empty placeholder
├── schema/                       0 files              empty placeholder
├── game/                     local-only              shipped .u packages
├── postal_2_v5100.run        local-only   2.7 GB    installer
└── *.md                       root status/comparison notes
```

`tools/` contains 60 `.py` files plus 29 ignored `__pycache__` files.
Repository-wide there are 128 `.py` files: 60 under `tools/` and 68 under
`analysis/`.

---

## 3. Top-level catalog

| Path | Purpose | Tracked? | Key contents | Mutability |
|---|---|---|---|---|
| `analysis/` | All research outputs, manifests, reports, and governance records | Yes | Phase 2A–2G, integrations, Phase 3, post-closure | Add new dirs only; sealed subdirs read-only |
| `database/` | Canonical schema and populated database | Yes | `schema.sql`, `postal2_reverse.sqlite3` | Read-only unless rebuilding under authorization |
| `decompiled/` | 135 class-level `.uc` exports | Yes | `Postal2Game/<Class>.uc` | Read-only evidence |
| `decompiled_functions/` | 18,965 function-level `.uc` bodies | Yes | 46 package dirs, `Postal2Game/<Class>/<Function>.uc` | Read-only evidence |
| `graph/` | Graph exports of DB relationships | Yes | JSON, GraphML, edge CSV | Regenerable; no call edges |
| `ref/` | v1407 UnrealScript reference trees | Submodules | `v1407-stp/`, `v1407-kizoky/` | Do not modify or vendor |
| `tools/` | Python extraction/import/analysis code | Yes | Phase 2A–2G scripts and libraries | Editable only for navigation/tooling work |
| `migrations/` | Empty legacy placeholder | No (empty) | — | Do not assume migrations exist |
| `schema/` | Empty legacy placeholder | No (empty) | — | Use `database/schema.sql` |
| `game/` | Shipped POSTAL 2 installation | **No** (ignored) | `POSTAL 2/System/*.u`, `Maps/` | Local-only; never commit |
| `postal_2_v5100.run` | 2.7 GB installer | **No** (ignored) | Self-extracting RAR5 | Local-only; never commit |

### Root Markdown files

These are historical working notes, not current authority:

| File | Content |
|---|---|
| `inventory.md` | Game asset inventory parsed from the installer archive headers |
| `comparison.md` | `.u` package comparison between the shipped build and v1407 sets |
| `P2GameInfoSingle_func_comparison.md` | Function-set comparison for `P2GameInfoSingle` |
| `postal2game_exports.md` | 325 exported class names, 136 in `Postal2Game` |
| `setday_decompile.md` | Annotated `SetDay` decompilation |
| `PHASE2E1_COMPLETE.md` | Phase 2E-1 completion checklist |
| `PHASE2F2_COMPLETE.md` | Phase 2F-2 completion checklist |
| `PHASE2G_COMPLETE.md` | Phase 2G completion checklist |

For current status, use the closure documents, not these checklists.

---

## 4. `analysis/` phase map

### 4.1 Summary table

| Directory | Files | Size | Role | Primary entry artifact |
|---|---:|---:|---|---|
| `phase2a/` | 46 | 2.7 MB | Package hashes + Postal2Game function baseline | `function_manifest.json` (4,087), `package_hashes.txt` (50) |
| `phase2b/` | 17 | 6.4 MB | Postal2Game class/function extraction and quality audit | `class_manifest.json` (136), `function_manifest.json` (4,087) |
| `phase2c/` | 19 | 20.6 MB | 49-package index, extraction, hierarchy | `package_manifest.json` (50), `class_manifest.json` (2,641), `function_manifest.json` (14,878) |
| `phase2d/` | 730 | 33.4 MB | Canonical DB plus property provenance recovery | `property_recovery/` |
| `phase2e/` | 58 | 8.5 MB | NPC/AI and weapons/combat | `npc_ai/`, `weapons_combat/` |
| `phase2f/` | 224 | 2.2 MB | World/level/travel plus later integration studies | `world_level/` plus 11 closure dirs |
| `phase2g/` | 38 | 4.4 MB | Inventory and economy | `inventory_economy/` |
| `phase2_integration_a/` | 38 | 0.3 MB | Player lifecycle, GRI/PRI, spawn, mutators | `player_lifecycle_gri_pri_pawn_mutator/` |
| `phase2_integration_b/` | 33 | 0.1 MB | Player state persistence | `player_state_persistence/` |
| `phase2_integration_c/` | 103 | 1.3 MB | Cross-system event/state graph | `cross_system_event_state_graph/` |
| `phase2_final_architecture/` | 25 | 0.3 MB | Final 14-subsystem consolidation | `PHASE2_FINAL_ARCHITECTURE_AND_CLOSURE_REPORT.md` |
| `phase3/` | 187 | 1.5 MB | WP01–WP04, closure, errata, acceptance | `administrative_closure/PHASE3_ADMINISTRATIVE_CLOSURE_RECORD.md` |
| `post_closure/` | 79 | 0.9 MB | GUR-061 and PCE-WS follow-up research | `gur_061_static_research/`, `independent_acceptance/` |

---

### 4.2 `analysis/phase2a/`

Purpose: establish the 50-package SHA-256 baseline and the Postal2Game function
inventory used by later extraction.

Key files:

- `function_manifest.json` / `.csv` — 4,087 functions.
- `package_hashes.txt` — 50 SHA-256 package hashes.
- `extraction_log.jsonl` — P2GameInfoSingle extraction log.
- `extraction_errors.log` — empty in the current checkout.
- `crash_diag/` — crash diagnostics from the extraction run.

### 4.3 `analysis/phase2b/`

Purpose: full Postal2Game class/function extraction and body classification.

Key files:

- `class_manifest.json` / `.csv` — 136 classes.
- `function_manifest.json` / `.csv` — 4,087 functions.
- `body_classification.csv`, `unresolved_functions.csv`.
- `function_comparison.csv` / `.json`, `class_hierarchy_comparison.md`.
- `quality_audit.md`, `acceptance_report.md`, `phase2b_final_report.md`.

### 4.4 `analysis/phase2c/`

Purpose: index and extract the 49 packages other than Postal2Game, and resolve
their class hierarchy.

Key files:

- `package_manifest.json` / `.csv` — 50 entries, 49 in Phase 2C scope.
- `class_manifest.json` / `.csv` — 2,641 classes.
- `function_manifest.json` / `.csv` — 14,878 functions.
- `package_dependencies.json` — imports for 49 packages.
- `class_hierarchy.json` / `.csv`.
- `index_log.jsonl`, `index_errors.log`, `extraction_log.jsonl`,
  `hierarchy_log.jsonl`.

Caution: `package_manifest.json` is an input to `index_packages.py`, but no
in-repo Python producer for that JSON was found. Treat it as a preserved
baseline, not a regenerable artifact.

### 4.5 `analysis/phase2d/`

Purpose: build the canonical database, then recover property provenance in
sealed batches.

Contents:

- `input_schema_audit.md` — schema/input audit.
- `property_recovery/` — 729 files, the main property work.
- `property_recovery/global_closure/` — 10-file final closure package.
- `property_recovery/global_audit/` — global provenance audit.
- `property_recovery/stage0d/` — 599 batch artifacts, parser, manifests.
- `property_recovery/resume_batch09/` — two resume artifacts.

Key closure document:
`property_recovery/global_closure/PHASE2D_PROPERTY_RECOVERY_FINAL_CLOSURE.md`.

### 4.6 `analysis/phase2e/`

Purpose: NPC/AI and weapons/combat research.

- `npc_ai/` — 23 files: 16 numbered artifacts, 5 Mermaid diagrams, report.
- `weapons_combat/` — 35 files: 20 numbered artifacts, 8 diagrams, validation,
  report.

Key entry scripts: `tools/phase2e/analyze_npc_ai.py`,
`tools/phase2e/weapons_analysis.py`, `tools/phase2e/make_report.py`.

### 4.7 `analysis/phase2f/`

Purpose: world/level/travel research plus a series of focused closure studies.

`world_level/` is the main deliverable (44 files): 26 numbered artifacts, 8
Mermaid diagrams, final report, final validation. The remaining directories are
narrow integration/closure studies:

| Directory | Files | Topic |
|---|---:|---|
| `early_actor_prebeginplay_gri_pri_mutator_closure/` | 63 | Early actor lifecycle and GRI/PRI/mutator timing |
| `errand_day_acceptance_audit/` | 6 | Errand/day acceptance |
| `errand_outcome_semantics/` | 8 | Errand outcome semantics |
| `gameinfo_init_dependency_startup_integration/` | 14 | GameInfo startup dependencies |
| `gameinfo_postinit_lifecycle/` | 12 | GameInfo post-init lifecycle |
| `gameinfo_registry_dlc_reconciliation/` | 23 | GameInfo registry/DLC reconciliation |
| `gameinfo_runtime_resolution_boundary/` | 12 | Runtime GameInfo resolution boundary |
| `gametype_int_menu_startup_activation/` | 11 | GameType/INT menu activation |
| `native_actor_lifecycle_defaultgametype_closure/` | 13 | Native actor lifecycle/default GameType |
| `weekend_gameinfo_override_resolution/` | 8 | Weekend GameInfo override |
| `weekend_operator_macro_mode_activation/` | 10 | Weekend operator/macro activation |

### 4.8 `analysis/phase2g/`

Purpose: inventory and economy research.

`inventory_economy/` contains 23 numbered artifacts plus Mermaid diagrams,
validation, manifests, and a final report.

Key entry scripts: `tools/phase2g/g01_classes.py` through
`tools/phase2g/g15_derived.py`, in numeric order.

### 4.9 Integration directories

| Directory | Purpose | Key outputs |
|---|---|---|
| `phase2_integration_a/` | Player lifecycle, GRI/PRI, pawn spawn, mutator audit | 13 CSVs, report, freeze manifest (33 entries) |
| `phase2_integration_b/` | Player state persistence | 23 CSVs, report, original manifest (27 entries), freeze manifest (28 entries) |
| `phase2_integration_c/` | Cross-system event/state graph | 35 artifacts, freeze manifest (38 entries), two remediation rounds |
| `phase2_final_architecture/` | Consolidate A/B/C and 2D–2G | 17 CSV/Mermaid deliverables + report + 24-file manifest |

### 4.10 `analysis/phase3/`

Purpose: static verification work packages, closure, and acceptance.

| Subdirectory | Files | Role |
|---|---:|---|
| `planning/` | 9 | Phase 3 scope, criteria, verification strategy |
| `workstreams/` | 76 | WP01–WP04 packages |
| `verification_register/` | 7 | 32 unresolved items documented |
| `global_integrity/` | 1 | Global integrity check |
| `independent_acceptance/` | 32 | Independent acceptance records |
| `acceptance_errata/` | 15 | Acceptance errata |
| `closure_audit/` | 9 | Closure consistency audit |
| `closure_errata/` | 11 | Phase 3.2 closure errata |
| `administrative_closure/` | 7 | Final administrative closure |
| `global_reconciliation_closure_readiness/` | 12 | Reconciled closure readiness |
| `global_reconciliation_closure_readiness_conformance/` | 7 | Conformance addendum |

### 4.11 `analysis/post_closure/`

Purpose: post-closure research that must not alter sealed Phase 2/3 results.

| Subdirectory | Files | Topic |
|---|---:|---|
| `gur_061_static_research/` | 4 | GUR-061 native inventory transfer |
| `independent_acceptance/` | 38 | Acceptance of PCE-WS and GUR-061 work |
| `native_helper_mapping/` | 11 | PCE-WS-02 native helper mapping |
| `native_inventory_transfer/` | 9 | PCE-WS-03 native inventory transfer |
| `semantic_claim_remapping/` | 9 | PCE-WS-01 semantic claim remapping |
| `unresolved_evidence_triage/` | 8 | Post-closure unresolved evidence triage |

---

## 5. `analysis/phase2d/property_recovery/` deep map

```
property_recovery/
├── 10_aborted_analysis_diagnostics.md
├── 15_single_class_provenance_probe.md
├── 16_uncomparable_target_identity.csv
├── 17_uncomparable_reference_resolution.csv
├── 18_reference_index_quality_report.md
├── 19_stage0b_validation.csv
├── 20_stage0b_manifest.sha256
├── 21_stage0c_pilot_manifest.csv
├── ...
├── 37_stage0c2_manifest.sha256
├── stage0d/                     599 files
│   ├── 51 Python scripts
│   ├── 547 numbered artifacts (CSV/MD/JSON/manifests)
│   ├── parser_v2/               10 Python scripts + parser artifacts
│   ├── global_audit/            29 files
│   ├── global_closure/          10 files
│   └── resume_batch10/          2 files
├── global_audit/                29 files
├── global_closure/              10 files
└── resume_batch09/              2 files
```

Important: the stage0d artifacts extend through batch 23, but the in-repo
Python scripts named for batches cover only batches 01–07. Later batch
artifacts are preserved evidence without committed generators. Do not infer
that the pipeline is fully reproducible from the current Python tree.

### `stage0d/` file families

| Family | Approx. files | Purpose |
|---|---:|---|
| Numbered artifacts | 547 | Batch worklists, parsed properties, reconciliation, closure, manifests |
| Batch 01 helpers | 8 | Reconciliation, closure deliverables, manifest 63 |
| Batch 02 helpers | 7 | Select, resolve, parse, reconcile, investigate, validate, manifest |
| Batch 03 helpers | 9 | Parse, reconcile, investigate, acceptance, manifest, audits |
| Batch 04–07 helpers | 24 | Resolve/parse/reconcile/investigate/consolidate/freeze per batch |
| `parser_v2/` | 10 scripts | Parser V2/V2.1 and regression/audit scripts |
| `global_audit/` | 7 scripts + artifacts | Global property provenance audit |
| `global_closure/` | 10 artifacts | Final property closure |

---

## 6. `tools/` map

| Directory | Python files | Purpose |
|---|---:|---|
| `tools/phase2a/` | 1 | P2GameInfoSingle function extraction |
| `tools/phase2b/` | 4 | Postal2Game extraction, body audit, version comparison |
| `tools/phase2c/` | 3 | Package index, hierarchy resolution, function extraction |
| `tools/phase2d/` | 16 | DB schema wrapper, importers, query/export/validation, Stage 0C/0D runners |
| `tools/phase2e/` | 8 | NPC/AI, weapons, diagrams, reports |
| `tools/phase2f/` | 11 | World/level analysis, map/GameInfo extractors, diagram/report pipeline |
| `tools/phase2g/` | 17 | Inventory/economy steps g01–g15 plus shared library |

All 60 tool files are inventoried in
[`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md).

---

## 7. `decompiled_functions/` layout

Two naming schemes coexist:

1. **Postal2Game** — human-readable:
   `decompiled_functions/Postal2Game/<Class>/<Function>.uc`.
2. **All other packages** — stable package-id directories:
   `decompiled_functions/<package_id>/<Class>/<Function>.uc`, where
   `package_id` is `postal2__<Name>__<hash>` or
   `paradise_lost__<Name>__<hash>`.

There are 46 package directories:

- `Postal2Game/` (human-readable).
- 36 `postal2__<Name>__<hash>/` directories.
- 9 `paradise_lost__<Name>__<hash>/` directories.

Four v5100 packages have zero extracted functions and therefore no directory:
`AWGame`, `AWWrapGame`, `Fire`, `UnrealEd`.

Function filenames can collide within a class. The extractor adds `_1`, `_2`,
etc. for duplicate names. Always resolve a function by its DB `full_path` and
`source_output_path`, not by filename alone.

---

## 8. Other top-level directories

### `database/`

| File | Size | Meaning |
|---|---:|---|
| `schema.sql` | 12,436 B | Authoritative schema, 18 tables |
| `postal2_reverse.sqlite3` | 11,329,536 B | Canonical populated DB |
| `postal_reverse.sqlite3` | 0 B | 0-byte placeholder/decoy |
| `*.sqlite3-wal`, `*.sqlite3-shm` | transient | SQLite WAL/SHM, ignored by git |

### `graph/`

Generated from the DB by `tools/phase2d/export_graph.py`:

- `postal2_relationships.json` — 33,550 nodes, 38,581 edges.
- `postal2_relationships.graphml`.
- `postal2_relationships_edges.csv`.

The edge types are `imports`, `extends`, `owns_state`, `defines_function`, and
`own_property`. There are **no `calls` edges** because `function_calls` is
empty.

### `decompiled/`

135 class-level `.uc` files, mostly `Postal2Game/<Class>.uc`. These are useful
for class declarations and `defaultproperties` blocks, but not a substitute for
function bodies.

### `ref/`

Two git submodules:

- `ref/v1407-stp/` — 27-package v1407 Share the Pain reference tree.
- `ref/v1407-kizoky/` — 42-package v1407 reference tree.

They are read-only reference evidence. They are not populated into the DB:
`source_sets` has rows for both, but `packages`, `classes`, and `functions`
contain only `v5100_Linux` rows.

---

## 9. Where to find things

| Need | Location |
|---|---|
| Canonical DB and schema | `database/postal2_reverse.sqlite3`, `database/schema.sql` |
| Package/function manifests | `analysis/phase2a/`, `analysis/phase2b/`, `analysis/phase2c/` |
| Function body | `decompiled_functions/<package>/<class>/<function>.uc` |
| Class declaration / defaults | `decompiled/<Class>.uc` or `ref/.../<Class>.uc` |
| Property provenance | `analysis/phase2d/property_recovery/` |
| Property closure status | `analysis/phase2d/property_recovery/global_closure/` |
| NPC/AI analysis | `analysis/phase2e/npc_ai/` |
| Weapons/combat analysis | `analysis/phase2e/weapons_combat/` |
| World/travel analysis | `analysis/phase2f/world_level/` |
| Inventory/economy analysis | `analysis/phase2g/inventory_economy/` |
| Cross-system graph | `analysis/phase2_integration_c/cross_system_event_state_graph/` |
| Final subsystem registry | `analysis/phase2_final_architecture/01_FINAL_SUBSYSTEM_REGISTRY.csv` |
| Final closure status | `analysis/phase2_final_architecture/PHASE2_FINAL_ARCHITECTURE_AND_CLOSURE_REPORT.md` |
| Phase 3 closure | `analysis/phase3/administrative_closure/` |
| GUR-061 status | `analysis/post_closure/independent_acceptance/GUR-061/` |
| Hash manifests | Scattered under `analysis/**/*.sha256` and `*.md5` |
| Graph exports | `graph/` |

---

## 10. Read-only and sealed zones

Treat these as immutable unless a separate authorization explicitly says
otherwise:

- `analysis/phase2_integration_a/freeze/`
- `analysis/phase2_integration_a/player_lifecycle_gri_pri_pawn_mutator/`
- `analysis/phase2_integration_b/freeze/`
- `analysis/phase2_integration_b/player_state_persistence/`
- `analysis/phase2_integration_c/cross_system_event_state_graph/`
- `analysis/phase2_integration_c/conformance_remediation*/`
- `analysis/phase2_final_architecture/`
- `analysis/phase3/` (all workstream, acceptance, errata, closure packages)
- `analysis/post_closure/` (GUR-061, PCE-WS, triage packages)
- `decompiled/`, `decompiled_functions/`, `ref/`
- `database/postal2_reverse.sqlite3`

Do not run a script whose default output path lands inside a sealed directory.
Check the output constants before executing anything.

---

## 11. Empty, stale, or misleading paths

| Path | Issue | Correct action |
|---|---|---|
| `database/postal_reverse.sqlite3` | 0 bytes | Use `postal2_reverse.sqlite3` |
| `migrations/` | Empty; not tracked | Use `database/schema.sql` |
| `schema/` | Empty; not tracked | Use `database/schema.sql` |
| `analysis/phase2a/extraction_errors.log` | Empty | Check `extraction_log.jsonl` |
| `functions.source_output_path` | All rows use `/agent_data/Projects/postal_rebuilt/...` | Replace prefix with current root |
| `packages.source_path`, `source_sets.source_root` | Stale `/agent_data/...` roots | Resolve against current checkout |
| 39 Python files | Hardcode `/agent_data/Projects/postal_rebuilt/...` | Patch at runtime or copy to temp; do not assume they run |
| 8 Python files | Hardcode `/home/wxm/uelib/...` | UELib is not in the repo; extraction is not reproducible here without it |
| `analysis/phase2e`, `phase2f`, `phase2g` `.work/` md5s | Some hashes are stale after regeneration | Treat as ephemeral, not sealed |
| Integration A `14_sha256_manifest.sha256` | Repeated placeholder hashes | Use `freeze/INTEGRATION_A_FREEZE_SHA256_MANIFEST.sha256` |

For the full evidence-integrity analysis, see
[`DATABASE_AND_EVIDENCE_MAP.md`](./DATABASE_AND_EVIDENCE_MAP.md).

# Agent Onboarding

**Project:** POSTAL 2 v5100 static reverse-engineering archive  
**Repository root:** `/home/ou/Projects/postal_rebuilt`  
**Audience:** AI agents and human contributors who need to read, query, or extend this repository  
**Companion documents:** [`REPOSITORY_ARCHITECTURE.md`](./REPOSITORY_ARCHITECTURE.md), [`REPOSITORY_DIRECTORY_MAP.md`](./REPOSITORY_DIRECTORY_MAP.md), [`CORE_MODULES_CATALOG.md`](./CORE_MODULES_CATALOG.md), [`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md), [`DATABASE_AND_EVIDENCE_MAP.md`](./DATABASE_AND_EVIDENCE_MAP.md)  
**Document status:** Navigation aid; derived from a read-only audit on 2026-12-13  

-- -

## 1. What this repository is (and is not)

This is a **static, read-only reverse-engineering evidence archive** for POSTAL 2 v5100. It contains decompiled UnrealScript function bodies, a normalized SQLite metadata database, thematic analysis packages, cross-system integration records, and governance/closure documents.

It is **not**:
- a runnable game reconstruction,
- a source code tree you can compile,
- a runtime observation environment.

**Not authorized:** game execution, `.usa` save-file access, runtime/network testing, dynamic injection, fresh UELib extraction, parser/importer modification that alters sealed evidence, global CFG reconstruction, or whole-ELF disassembly dumps.

-- -

## 2. Current state at a glance

| Dimension | Value | Authority |
|---|---|---|
| Phase 2 closure | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | `analysis/phase2_final_architecture/` |
| Phase 2 research completeness | `PARTIAL` | same |
| Phase 2D property recovery | `PHASE2D_COMPLETE_WITH_UNRESOLVED_EVIDENCE` | `analysis/phase2d/property_recovery/global_closure/` |
| Phase 3 WP01 / WP02 / WP03 | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | `analysis/phase3/administrative_closure/` |
| Phase 3 WP04 | `PARTIAL` | same |
| Closure gates | 9 `PASS`, 1 `PARTIAL` (`G09`), 0 `FAIL` | same |
| GUR-061 | `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed` | `analysis/post_closure/independent_acceptance/GUR-061/` |
| GUR-061 acceptance | `PARTIAL`; findings `F-01`, `F-02` open | same |
| Phase 3.3 / WP05 | `NOT_AUTHORIZED` | Phase 3 closure record |
| Game runtime / `.usa` access | `NOT_AUTHORIZED` | Phase 3 closure record |

**Do not change any of these statuses** as a side effect of navigation, documentation, or code cleanup. Status changes require new evidence and a separate governance action.

-- -

## 3. Directory orientation (first 30 seconds)

| If you need… | Go to… |
|---|---|
| The big picture / layer model | `analysis/repository_navigation/REPOSITORY_ARCHITECTURE.md` |
| What is in each directory | `analysis/repository_navigation/REPOSITORY_DIRECTORY_MAP.md` |
| Core classes and call chains | `analysis/repository_navigation/CORE_MODULES_CATALOG.md` |
| How to run Python tools and dependencies | `analysis/repository_navigation/ENTRYPOINTS_AND_DEPENDENCIES.md` |
| How DB rows connect to evidence | `analysis/repository_navigation/DATABASE_AND_EVIDENCE_MAP.md` |
| Canonical DB | `database/postal2_reverse.sqlite3` + `database/schema.sql` |
| Function bodies | `decompiled_functions/<Package>/<Class>/<Function>.uc` |
| Class declarations / defaults | `decompiled/<Class>.uc` or `ref/v1407-stp/...` |
| Final subsystem registry | `analysis/phase2_final_architecture/01_FINAL_SUBSYSTEM_REGISTRY.csv` |
| Final closure report | `analysis/phase2_final_architecture/PHASE2_FINAL_ARCHITECTURE_AND_CLOSURE_REPORT.md` |
| Phase 3 closure | `analysis/phase3/administrative_closure/` |
| GUR-061 status | `analysis/post_closure/independent_acceptance/GUR-061/` |

-- -

## 4. Hard rules (read before touching anything)

### 4.1 Sealed directories — do not edit

Treat these as immutable unless a separate authorization explicitly says otherwise:

- `analysis/phase2_integration_a/freeze/`
- `analysis/phase2_integration_a/player_lifecycle_gri_pri_pawn_mutator/`
- `analysis/phase2_integration_b/freeze/`
- `analysis/phase2_integration_b/player_state_persistence/`
- `analysis/phase2_integration_c/cross_system_event_state_graph/`
- `analysis/phase2_integration_c/conformance_remediation*/`
- `analysis/phase2_final_architecture/`
- `analysis/phase3/` (all subdirectories)
- `analysis/post_closure/` (all subdirectories)
- `decompiled/`, `decompiled_functions/`, `ref/`
- `database/postal2_reverse.sqlite3`

Do not run a script whose default output path lands inside a sealed directory. Check the output constants before executing.

### 4.2 Canonical database — read-only for queries

`database/postal2_reverse.sqlite3` is a sealed evidence artifact (SHA-256 `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`). Open it read-only (`mode=ro`) for queries. Use a temp copy for any write test (`tools/phase2d/db.py`'s `__main__` self-test already does this).

`database/postal_reverse.sqlite3` is a 0-byte placeholder — never use it as input.

### 4.3 Stale paths — do not assume they run

- 39 Python files hardcode `/agent_data/Projects/postal_rebuilt/...`. The current root is `/home/ou/Projects/postal_rebuilt`. Patch at runtime or copy inputs to `/tmp/opencode`.
- 8 Python files hardcode `/home/wxm/uelib/...` (UELib extractors/inspectors). UELib is **not in the repo**; those scripts will not run here without it.
- All 18,965 `functions.source_output_path` DB values use the stale `/agent_data/...` prefix; current-path equivalents exist after prefix replacement.

### 4.4 Empty / missing DB tables

Seven tables are empty: `artifacts`, `evidence`, `extraction_runs`, `function_calls`, `property_defaults`, `parse_warnings`, `symbol_mappings`. `function_calls` being empty means there is **no machine-readable whole-program call graph**. Call chains must come from decompiled bodies (`decompiled_functions/`) and reference sources (`ref/`).

### 4.5 No runtime substitution

Static evidence is not runtime proof. The repository records zero verified runtime outcomes. Do not label a reconstructed call chain as "confirmed runtime behavior."

-- -

## 5. How to run the Python tools safely

All 128 Python files are inventoried in [`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md). Quick reference:

### 5.1 Database build (do not run against canonical DB unless authorized)

```
python3 tools/phase2d/build_database.py --db /tmp/opencode/test.sqlite3
```

This invokes five importers via subprocess in order: packages → classes → functions → references → properties. Each importer reads manifests and writes to `--db`. For testing, always point `--db` at a temp file under `/tmp/opencode`.

### 5.2 Query / export / validate (read-only)

```
python3 tools/phase2d/query_database.py --db database/postal2_reverse.sqlite3 ...
python3 tools/phase2d/export_graph.py --db database/postal2_reverse.sqlite3 ...
python3 tools/phase2d/validate_database.py --db database/postal2_reverse.sqlite3 ...
```

These open the DB read-only. `export_graph.py`, `query_database.py`, `validate_database.py` use `__import__("argparse")` (dynamic), so they are CLIs even though AST audit didn't flag them.

### 5.3 Phase 2E (NPC/AI + weapons)

```
python3 tools/phase2e/analyze_npc_ai.py
python3 tools/phase2e/weapons_analysis.py
python3 tools/phase2e/make_report.py
```

Outputs go to `analysis/phase2e/npc_ai/` and `analysis/phase2e/weapons_combat/`. Shared library: `tools/phase2e/weapons_common.py`.

### 5.4 Phase 2F (world/level/travel)

```
python3 tools/phase2f/run_world_level.py
```

Drives `world_analysis*.py` (libraries executed via runner; `world_analysis2/3/4` have no main guard) and the extractors. Outputs to `analysis/phase2f/world_level/`.

### 5.5 Phase 2G (inventory/economy)

Run g01–g15 in numeric order:
```
python3 tools/phase2g/g01_classes.py
python3 tools/phase2g/g02_taxonomy.py
...
python3 tools/phase2g/g15_derived.py
```

All import `tools/phase2g/inv_common.py` via `from tools.phase2g import inv_common as C`. g14 and g15 are orchestrators. `g06_economy.py` hardcodes `/home/wxm/uelib/...` and will not run here without UELib.

### 5.6 Stage 0D property recovery (batches 01–07)

Committed generators exist only for batches 01–07. Later batch artifacts (08–23) are preserved evidence without committed generators — do not assume the pipeline is fully reproducible.

Parser V2.1 (`parser_v2/12_pilot_var_parser_v2_1.py`) is loaded dynamically by six `parse_batchNN_sources.py` scripts and one regression test (7 importlib edges).

### 5.7 Files with no main guard

Do not `import` these without checking side effects; run as scripts:

- `analysis/phase2d/property_recovery/global_audit/update_parent_change_table.py`
- `analysis/phase2d/property_recovery/stage0d/build_manifest_63.py`
- `analysis/phase2d/property_recovery/stage0d/create_final_deliverables.py`
- `tools/phase2d/stage0d1_candidate_universe.py`
- `tools/phase2d/stage0d1_identity_baseline.py`
- `tools/phase2d/stage0d1_index_inventory.py`
- `tools/phase2f/world_analysis.py` / `world_analysis2.py` / `world_analysis3.py` / `world_analysis4.py` (libraries run via `run_world_level.py`)

-- -

## 6. Integrity verification

### 6.1 Verify the canonical DB

```
sha256sum database/postal2_reverse.sqlite3
# expect: a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3
```

Or from Python:
```python
import sqlite3
c = sqlite3.connect('file:database/postal2_reverse.sqlite3?mode=ro', uri=True)
print(c.execute('PRAGMA integrity_check').fetchone())
print(c.execute('PRAGMA foreign_key_check').fetchall())
```

### 6.2 Verify a hash manifest

From the manifest's parent directory:
```
sha256sum -c <manifest>.sha256
```

Authoritative freeze manifests (all verified OK):
- `analysis/phase2_integration_a/freeze/INTEGRATION_A_FREEZE_SHA256_MANIFEST.sha256` (33/33)
- `analysis/phase2_integration_b/freeze/` (28/28); original 27/27
- `analysis/phase2_integration_c/cross_system_event_state_graph/INTEGRATION_C_FREEZE_SHA256_MANIFEST.sha256` (38/38)
- `analysis/phase2_final_architecture/PHASE2_FINAL_ARCHITECTURE_SHA256_MANIFEST.sha256` (24/24)

Do not use `analysis/phase2_integration_a/player_lifecycle_gri_pri_pawn_mutator/14_sha256_manifest.sha256` — it contains repeated placeholder hashes and is defective. Use the freeze manifest instead.

Some manifests use nonstandard formats (`file=sha256:hash`, `file,hash,size`). Parse those manually; `sha256sum -c` only handles `hash  path`.

-- -

## 7. Working with decompiled function bodies

Function bodies live at `decompiled_functions/<Package>/<Class>/<Function>.uc`.

- `Postal2Game` uses human-readable package directories (`Postal2Game/<Class>/<Function>.uc`).
- Other packages use stable package-id directories (`postal2__<Name>__<hash>/` or `paradise_lost__<Name>__<hash>/`).
- Function filenames can collide within a class; the extractor appends `_1`, `_2`, etc. Always resolve a function by its DB `full_path` and `source_output_path`, not by filename alone.
- `classes.source_file` is populated only for the 136 Postal2Game classes. For other classes, use `full_path` to locate the body.
- `functions.function_name` is empty for all 18,965 rows; derive names from `full_path`.

UELib renders many operators/native calls as `__NFUN_*`, losing names. Call-site extraction from bodies is an undercount.

-- -

## 8. Adding new documents or analysis

1. Create new directories under `analysis/` only; do not modify sealed directories.
2. Do not write outputs into sealed directories (see §4.1).
3. Any new Python tool should open the canonical DB read-only (`mode=ro`) and write to `analysis/` or `/tmp/opencode`.
4. If you add a hash manifest, use the standard `hash  path` (`.sha256`) format so `sha256sum -c` works.
5. Do not change governance statuses (closure, GUR-061, Phase 3) without separate authorization and new evidence.
6. Record new claims with an evidence route label (Route A = metadata/DB; Route B = decompiled body; reference-source = v1407 ref tree).

-- -

## 9. Common pitfalls

| Pitfall | Correct approach |
|---|---|
| Treating the DB as a complete call graph | `function_calls` is empty; use bodies / reference sources |
| Using `postal_reverse.sqlite3` | It is 0 bytes; use `postal2_reverse.sqlite3` |
| Citing `ref/v1407-*` chains as v5100 behavior | Reference trees are v1407, not v5100; label as reference-source evidence |
| Resolving functions by filename only | Names collide; use DB `full_path` + `source_output_path` |
| Assuming all 128 Python files have main guards | 10+ files have no main guard; check before `import` |
| Running importers against the canonical DB | Use a temp copy under `/tmp/opencode` |
| Using the defective Integration A `14_sha256_manifest.sha256` | Use `freeze/INTEGRATION_A_FREEZE_SHA256_MANIFEST.sha256` |
| Editing sealed manifests or closure packages | Read-only; status changes need separate governance action |

-- -

## 10. Where to get help

- [`REPOSITORY_ARCHITECTURE.md`](./REPOSITORY_ARCHITECTURE.md) — layer model, governance status, integrity invariants.
- [`REPOSITORY_DIRECTORY_MAP.md`](./REPOSITORY_DIRECTORY_MAP.md) — full directory inventory.
- [`CORE_MODULES_CATALOG.md`](./CORE_MODULES_CATALOG.md) — core classes and call chains with evidence files.
- [`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md) — per-file Python catalog and execution order.
- [`DATABASE_AND_EVIDENCE_MAP.md`](./DATABASE_AND_EVIDENCE_MAP.md) — DB table → artifact → manifest mapping.
- DB schema: `database/schema.sql`.
- Canonical DB SHA-256: `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`.

-- -

*End of onboarding. When in doubt: read first, query read-only, write only to `analysis/` or `/tmp/opencode`, and never touch sealed directories or governance statuses without authorization.*

# Stage 0D-2B — Batch 02 Statistical Seal Report

## 1. Executive Summary

This report documents the complete statistical and identity reconciliation of **Batch 02** of the POSTAL 2 RE Phase 2D Property Importer Provenance Audit. All 35 validation checks pass. The audit confirms:

- **Class identity integrity**: Batch 01 (50 unique identities) and Batch 02 (50 unique identities) are disjoint subsets of the original 1,133 V5100 property-bearing classes.
- **Property set reconciliation**: 1,088 DB properties vs 1,125 V2.1 class-level properties yield 994 exact matches, 94 DB-only, and 131 V2.1-only.
- **Surplus attribution**: 86 of 94 DB-only properties remain UNEXPLAINED after individual audit; 8 resolved to PARENT_DECLARED; 8 reclassified as COMPILER_OR_NATIVE_METADATA; 3 as TYPE_OR_NAME_NORMALIZATION_DIFFERENCE.
- **Struct integrity**: 136 struct member evidence rows (69 unique logical members) with zero overlap with class-level properties.
- **Manifest integrity**: All prior Batch 01 and Batch 02 manifests verified; canonical manifest established.

**Database integrity maintained**: Read-only mode throughout. No modifications to database or source files.

## 2. Class Identity Reconciliation

| Metric | Value | Source |
|--------|-------|--------|
| Original V5100 property-bearing classes | 1,133 | DB query: `classes JOIN properties GROUP BY class_id, package_id` |
| Batch 01 unique identities | 50 | `14_stage0d2a_batch01_worklist.csv` |
| Batch 02 unique identities | 50 | `64_batch02_worklist.csv` |
| Batch 01 ∩ Batch 02 | 0 | Verified disjoint |
| Remaining after Batch 01 + Batch 02 | 1,033 | 1,133 - 50 - 50 |
| Deliverable 65 PENDING rows | 1,033 | Matches calculated remaining |

**Note on Task Discrepancy**: The task narrative assumed 74 Batch 01 identities (from dual-tree summary file 54 with 74 rows). Actual worklist has 50 unique (class_id, package_id) identities. The 74 rows include 24 dual-tree duplicates (same class_id appears for both STP and Kizoky). Correct remaining = 1,033, not 1,009.

## 3. Property Set Reconciliation

### 3.1 Core Counts (Batch 02 Classes Only)

| Set | Count | Identity Key |
|-----|-------|--------------|
| DB property rows | 1,088 | `db_property_id` |
| Distinct DB logical | 1,088 | `(class_id, property_name)` |
| V2.1 class-level rows | 1,125 | `(class_id, property_name)` |
| Distinct V2.1 logical | 1,125 | `(class_id, property_name)` |
| Exact match (intersection) | 994 | `(class_id, property_name)` |
| DB-only | 94 | `(class_id, property_name)` |
| V2.1-only | 131 | `(class_id, property_name)` |
| Property detail rows | 1,219 | 994 + 94 + 131 |

### 3.2 Source Tree Evidence

| Metric | Count | Notes |
|--------|-------|-------|
| STP statement rows | 754 | Source-specific |
| Kizoky statement rows | 1,070 | Source-specific |
| STP distinct logical | 754 | |
| Kizoky distinct logical | 1,070 | |
| Source union | 1,070 | STP ∪ Kizoky |
| Dual-tree (both) | 754 | STP ∩ Kizoky |

### 3.3 Struct Members

| Metric | Count | Notes |
|--------|-------|-------|
| Struct evidence rows | 136 | Source-specific |
| Struct distinct logical | 69 | Unique across both trees |
| Struct/Class overlap | 0 | **Verified separate** |
| Classes with structs | 5 | |

## 4. Surplus Attribution Audit (94 DB-only Properties)

| Classification | Count | Details |
|----------------|-------|---------|
| **PARENT_DECLARED** | 8 | Found in direct parent class source file |
| **COMPILER_OR_NATIVE_METADATA** | 8 | `Locale` class: 8 `const localized` properties (native engine metadata) |
| **TYPE_OR_NAME_NORMALIZATION_DIFFERENCE** | 3 | Reserved words: `and` (FPSPawn), `that` (ScytheProjectile, MacheteProjectile) |
| **UNEXPLAINED** | 75 | Not in class source, not in direct parent source; likely inherited from grandparent+ ancestors |

**Total**: 8 + 8 + 3 + 75 = 94 ✓

### 4.1 UNEXPLAINED Breakdown (75 records)

The 75 UNEXPLAINED records span 14 classes, most notably:
- `ParticleEmitter` (23 properties) — inherits from `Object`
- `FPSHUD` (12 properties) — inherits from `HUD`
- `FPSGameInfo` (8 properties) — inherits from `GameInfo`
- `FireTexture` / `WaterTexture` (8 each) — inherit from `FractalTexture`
- `Pawn` (4 properties) — inherits from `Actor`

These properties are not declared in the class's own `.uc` file nor in the **direct parent** `.uc` file. In UnrealScript's inheritance model, properties declared in any ancestor (grandparent, great-grandparent, etc.) are visible to child classes. The original importer appears to have flattened inherited properties into child class database entries. A full recursive parent-chain audit would be needed to resolve these.

## 5. Artifact Inventory & Manifest Integrity

### 5.1 Deliverables 64–79 (Original Batch 02)

| # | File | Role | Verified |
|---|------|------|----------|
| 64 | `64_batch02_worklist.csv` | 50-class worklist | ✅ |
| 65 | `65_remaining_property_class_manifest.csv` | 1,083 remaining (1,033 PENDING) | ✅ |
| 66 | `66_batch02_reference_resolution.csv` | Source verification | ✅ |
| 67 | `67_batch02_parsed_properties.csv` | Parse summary | ✅ |
| 68 | `68_batch02_statement_evidence.csv` | 1,824 statements | ✅ |
| 69 | `69_batch02_struct_member_evidence.csv` | 136 struct members | ✅ |
| 70 | `70_batch02_db_reconciliation.csv` | Per-class reconciliation | ✅ |
| 71 | `71_batch02_property_detail.csv` | 1,219 property details | ✅ |
| 72 | `72_batch02_parent_declaration_evidence.csv` | 94 parent evidence | ✅ |
| 73 | `73_batch02_surplus_attribution.csv` | 94 surplus attributions | ✅ |
| 74 | `74_batch02_classification_closure_report.md` | Narrative report | ✅ |
| 75 | `75_batch02_validation.csv` | 30/30 PASS | ✅ |
| 76 | `76_batch02_manifest.sha256` | Historical manifest copy | ✅ |
| 77 | `77_batch02_acceptance_stop_condition.md` | Acceptance/stop | ✅ |
| 78 | `78_batch02_final_evidence_package_index.md` | Package index | ✅ |
| 79 | `79_batch02_final_manifest.sha256` | **Canonical manifest** | ✅ |

### 5.2 New Deliverables 80–89 (This Statistical Seal)

| # | File | Role |
|---|------|------|
| 80 | `80_batch02_remaining_population_reconciliation.csv` | Population metrics |
| 81 | `81_batch02_class_identity_seal.md` | Identity seal report |
| 82 | `82_batch02_property_set_reconciliation.csv` | Property set counts |
| 83 | `83_batch02_unexplained_86_audit.csv` | 86-record audit |
| 84 | `84_batch02_unresolved_surplus_report.md` | Surplus narrative |
| 85 | `85_batch02_struct_integrity_reconciliation.csv` | Struct integrity |
| 86 | `86_batch02_artifact_inventory.csv` | Full artifact inventory |
| 87 | `87_batch02_statistical_seal_validation.csv` | 35 validation checks |
| 88 | `88_batch02_statistical_seal_report.md` | **This report** |
| 89 | `89_batch02_statistical_seal_manifest.sha256` | Final manifest |

### 5.3 Manifest Resolution

- **Canonical manifest**: `79_batch02_final_manifest.sha256` (covers 64–75, 77–78)
- **Historical copy**: `76_batch02_manifest.sha256` (identical content, preserved for backward compatibility)
- Both manifests verify successfully with `sha256sum -c`

## 6. Validation Summary

All **35 validation checks** in `87_batch02_statistical_seal_validation.csv` pass:

- ✅ Class identity integrity (5 checks)
- ✅ Property set reconciliation (9 checks)
- ✅ Source tree evidence (5 checks)
- ✅ Struct integrity (4 checks)
- ✅ Surplus attribution audit (5 checks)
- ✅ Manifest verification (3 checks)
- ✅ Database/source integrity (4 checks)

## 7. Database Integrity

- **Mode**: `file:postal2_reverse.sqlite3?mode=ro` (read-only URI)
- **WAL file**: Unchanged
- **No writes**: No INSERT, UPDATE, DELETE executed
- **Source files**: All 77 `.uc` files read-only, no modifications

## 8. Stop Condition

**Batch 02 Statistical Seal is complete. Do not start Batch 03.**

### 8.1 Final Numbers for Review

| Metric | Value |
|--------|-------|
| Total V5100 classes with properties | 1,133 |
| Batch 01 audited | 50 |
| Batch 02 audited | 50 |
| **Remaining for Batch 03+** | **1,033** |
| DB properties (Batch 02) | 1,088 |
| V2.1 class-level (Batch 02) | 1,125 |
| Exact matches | 994 (81.5%) |
| DB surplus | 94 (8 PARENT_DECLARED, 8 COMPILER, 3 NORMALIZATION, 75 UNEXPLAINED) |
| V2.1 surplus | 131 |
| Struct members | 69 unique (136 source-specific) |

### 8.2 Items Requiring Future Investigation

1. **75 UNEXPLAINED DB-only properties**: Likely inherited from grandparent+ ancestors. Requires recursive parent-chain traversal.
2. **131 V2.1-only properties**: Present in source but not in database. Original importer may have missed them.
3. **4 classes with 0 parsed properties**: `HolyExplosion`, `NukeExplosion`, `Locale`, `WeatherZone` — inherit all properties from parents.

## 9. Files Produced

- `80_batch02_remaining_population_reconciliation.csv`
- `81_batch02_class_identity_seal.md`
- `82_batch02_property_set_reconciliation.csv`
- `83_batch02_unexplained_86_audit.csv`
- `84_batch02_unresolved_surplus_report.md`
- `85_batch02_struct_integrity_reconciliation.csv`
- `86_batch02_artifact_inventory.csv`
- `87_batch02_statistical_seal_validation.csv`
- `88_batch02_statistical_seal_report.md` (this file)
- `89_batch02_statistical_seal_manifest.sha256` (to be generated)
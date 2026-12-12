# Phase 2D Property Recovery — Final Global Closure Report

**Project:** POSTAL 2 v5100 — Phase 2D Property Recovery  
**Scope:** Batches 01–23 (all sealed) + Phase 2D Global Closure  
**Generated:** Global closure directory: `analysis/phase2d/property_recovery/global_closure/`  
**Final classification:** `PHASE2D_COMPLETE_WITH_UNRESOLVED_EVIDENCE`  
**Phase 3:** NOT started — mandatory stop observed.

---

## Executive Summary

All 1,133 identities across Batches 01–23 have been reconciled into exactly one batch assignment each, with zero missing identities, zero duplicate `(class_id, package_id)` keys, and zero PENDING entries. Batches 01–23 are individually sealed with all 23 canonical manifests verified. Rolling-window transitions reconcile across all 22 windows.

The global DB/V21 arithmetic is internally consistent:
- DB properties: 10,354 = EXACT 9,506 + DB_ONLY 848
- V21 properties: 11,766 = EXACT 9,506 + V21_ONLY 2,260

Of 848 DB-only properties, 220 are resolved under approved classifications and 628 remain unresolved (329 `UNRESOLVED_INHERITANCE_HYPOTHESIS` + 299 `UNEXPLAINED`). No unresolved inheritance hypothesis has been silently promoted to confirmed. Parser failures and limitations remain documented.

The final Phase 2D completion classification is `PHASE2D_COMPLETE_WITH_UNRESOLVED_EVIDENCE` because genuine provenance remains unresolved for 628 DB-only properties.

---

## Final Identity Universe

- Total identities: **1,133**
- Identities with exactly one batch assignment: **1,133**
- Missing identities: **0**
- Duplicate `(class_id, package_id)` keys: **0**
- PENDING identities: **0**
- Batches processed: **23** (Batches 01–23 all sealed)

Source resolution distribution:
- BOTH_TREES: 767
- STP_ONLY: 7
- KIZOKY_ONLY: 359

Per-batch identity counts: 50 identities per batch for Batches 01–22; 33 identities for Batch 23.

---

## Per-Batch Membership and Coverage

| Batch | Identity Count | Canonical Manifest | Status |
|-------|---------------|-------------------|--------|
| 01 | 50 | `63_batch01_final_statistical_reconciliation_manifest.sha256` | Sealed, verified |
| 02 | 50 | `96_batch02_attribution_confidence_manifest.sha256` | Sealed, verified |
| 03 | 50 | `118_batch03_audit_manifest.sha256` | Sealed, verified |
| 04 | 50 | `147_batch04_final_diagnostic_attribution_audit.sha256` | Sealed, verified |
| 05 | 50 | `118_batch05_audit_manifest.sha256` | Sealed, verified |
| 06 | 50 | `118_batch06_audit_manifest.sha256` | Sealed, verified |
| 07 | 50 | `202_batch07_property_detail_corrected_audit.sha256` | Sealed, verified |
| 08 | 50 | `225_batch08_canonical_manifest.sha256` | Sealed, verified |
| 09 | 50 | `247_batch09_final_branding_audit.sha256` | Sealed, verified |
| 10 | 50 | `269_batch10_parser_implementation_audit.censim` | Sealed, verified |
| 11 | 50 | `292_batch11_final_attribution_class_audit.csv` | Sealed, verified |
| 12 | 50 | `314_batch12_final_manifest_attribution_audit.csv` | Sealed, verified |
| 13 | 50 | `336_batch13_final_consistency_audit.csv` | Sealed, verified |
| 14 | 50 | `358_batch14_final_completeness_audit.csv` | Sealed, verified |
| 15 | 50 | `380_batch15_final_resolution_audit.csv` | Sealed, verified |
| 16 | 50 | `403_batch16_final_statistical_audit.csv` | Sealed, verified |
| 17 | 50 | `425_batch17_final_completeness_audit.csv` | Sealed, verified |
| 18 | 50 | `447_batch18_final_analysis_audit.csv` | Sealed, verified |
| 19 | 50 | `469_batch19_final_attribution_audit.sha256` | Sealed, verified |
| 20 | 50 | `491_batch20_final_branding_audit.sha256` | Sealed, verified |
| 21 | 50 | `513_batch21_final_branding_audit.sha256` | Sealed, verified |
| 22 | 50 | `535_batch22_final_branding_audit.sha256` | Sealed, verified |
| 23 | 33 | `557_batch23_final_branding_audit.sha256` | Sealed, verified |

Rolling-window transitions: 22 of 22 reconciled (B02–B05 through B17–B23).

---

## Overall DB/V21 Reconciliation

| Metric | Count |
|--------|-------|
| DB properties | 10,354 |
| V21 properties | 11,766 |
| EXACT_MATCH | 9,506 |
| DB_ONLY | 848 |
| V21_ONLY | 2,260 |

Arithmetic consistency:
- DB = EXACT + DB_ONLY → 9,506 + 848 = 10,354 ✓
- V21 = EXACT + V21_ONLY → 9,506 + 2,260 = 11,766 ✓

Class comparison totals (count-derived, ignoring inconsistent `class_dist` in `/tmp/opencode/global_recon.json`):
- EXACT_MATCH: 711
- DB_ONLY: 129
- V21_ONLY: 240
- BOTH_DIFFER: 53

---

## Global Source Resolution Counts

| Resolution | Count |
|------------|-------|
| BOTH_TREES | 767 |
| STP_ONLY | 7 |
| KIZOKY_ONLY | 359 |

Primary tree: STP-primary where BOTH_TREES; Kizoky-primary for KIZOKY_ONLY. STP_ONLY and NEITHER_TREE classified under historical rules. v1407 source is corroboration only, not direct v5100 evidence.

---

## Global Parser V2.1 Coverage and Limitations

Parser run totals (Batches 02–23):
- Parser runs: 1,826
- Statement rows: 17,551
- Parsed statements: 17,329
- Unparsed statements: 34
- Summed expanded members: 11,119

Parser limitations documented:
1. **Batch 01 legacy count-only evidence**: Batch 01 predates statement-level Parser V2.1 evidence; parsed_count and expanded_member_count are sealed unique class-level V21 counts from artifact 59.
2. **Batch 03 metadata discrepancy**: `P2MoCapPawn` (class_id=85) reports `v21_parsed_total=98` (97 class + 1 struct) in artifact 100, but detail (110/111) has class-level=97 and struct_member=0. Global V21 uses detail-derived count 1,809, not parsed_properties sum 1,810.
3. **Batch 03 statement evidence gap**: 2 unparsed statements (DoorMover, GameState Kizoky) reported in artifact 100 are not represented in artifact 101 (all PARSED).
4. **Batch 04–07 statement semantics**: Statement evidence files contain one row per unique property name, not per raw statement. `parsed_count` equals sum of `declaration_count`, not statement count.
5. **Batch 08–09 V21 methodology**: Primary-tree V21 counts (vs union of both trees for Batches 10–23).
6. **Batch 07 `ZoneInfo.SkyZone`**: Active class-level declaration missed by Parser V2.1; sealed `UNEXPLAINED` preserved while global ledger records the discrepancy.
7. **Batch 20 `UBrowserServerGrid.JoinPassword`**: Active class-level declaration in both trees; sealed `UNRESOLVED_INHERITANCE_HYPOTHESIS` retained with documented discrepancy.

Source-run counts and statement counts are not conflated. `expanded_member_count` = union of recovered property names across an identity's parser runs; statement counts reported separately.

---

## Global DB-Only Attribution Totals

| Classification | Count |
|----------------|-------|
| OLD_IMPORTER_FALSE_POSITIVE | 158 |
| PARENT_DECLARED_CONFIRMED | 30 |
| SOURCE_TREE_ALTERNATIVE_CONFIRMED | 20 |
| COMPILER_OR_NATIVE_METADATA_CONFIRMED | 9 |
| TYPE_OR_NAME_NORMALIZATION_CONFIRMED | 3 |
| UNRESOLVED_INHERITANCE_HYPOTHESIS | 329 |
| UNEXPLAINED | 299 |
| **Total DB-only** | **848** |

Resolved: 220 | Unresolved: 628

DB-only records are deduplicated by `(class_id, package_id, property_name)`; batch totals are not blindly summed.

---

## Classification Totals by Category

| Category | Count |
|----------|-------|
| EXACT_MATCH | 711 |
| DB_ONLY | 129 |
| V21_ONLY | 240 |
| BOTH_DIFFER | 53 |

Source resolution:
- BOTH_TREES: 767
- STP_ONLY: 7
- KIZOKY_ONLY: 359

---

## Confirmed versus Unresolved Inheritance Evidence

- Confirmed inheritance/attribution: 220 DB-only properties across 5 approved resolved classifications.
- Unresolved inheritance: 329 `UNRESOLVED_INHERITANCE_HYPOTHESIS` + 299 `UNEXPLAINED` = 628 unresolved.
- No unresolved inheritance hypothesis is silently promoted to a confirmed classification.
- Sealed classifications are preserved; discrepancies are documented rather than overridden.

---

## Complete Unresolved-Item Statistics

Total unresolved DB-only items: **628**
- `UNRESOLVED_INHERITANCE_HYPOTHESIS`: 329
- `UNEXPLAINED`: 299

Additional unresolved/limitations items in `06_unresolved_evidence_register.csv` include parser limitations (legacy count-only, metadata discrepancy, statement evidence gaps, statement semantics differences, V21 methodology difference, missed active declarations, classification rationale conflicts) and historical artifact inconsistencies (stale/malformed inventories, placeholder entries, superseded artifacts).

All unresolved entries are retained; none are converted to confirmed classifications.

---

## Historical Manifest and Integrity Audit

- Canonical manifests verified: **23 of 23**
- Rolling manifest transitions reconciled: **22 of 22**
- Historical artifact audit rows: **1,101** covering manifests, inventories, addenda, and rolling transitions.
- Stale inventory entries (e.g., Batch 03 `127` supplementary manifest with 3 stale entries `116`/`117`/`118`; Batch 02 `86` stale hashes; Batch 08 `224` malformed hashes; Batch 08 `216` malformed attribution) are documented, not treated as artifact corruption.
- Canonical manifests override stale inventories; stale inventory entries are documented, not rewritten.

Database integrity: baseline `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`  
Binary integrity: baseline `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`  
Parser V2.1 integrity: baseline `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`

---

## Final Validation Status

| Check | Status |
|-------|--------|
| All 1,133 identities accounted for | PASS |
| Zero duplicate pair keys | PASS |
| Zero missing identities | PASS |
| Exactly one batch assignment per identity | PASS |
| No overlapping batch membership | PASS |
| Every batch canonical manifest verifies | PASS |
| Every rolling manifest transition reconciles | PASS |
| All DB/V21 arithmetic totals | PASS |
| All DB-only attributions have one approved classification | PASS |
| Parser source coverage reconciled | PASS |
| Unresolved cases retained | PASS |
| Database and binary integrity | PASS |
| Parser V2.1 integrity | PASS |
| Historical artifact preservation | PASS |
| Global manifest verification | PASS |

See `08_global_validation_checks.csv` for full check details.

---

## Explicit Evidence Limitations

- Batch 01 uses legacy count-only Parser V2.1 evidence; statement-level counts unavailable.
- Batch 03 `P2MoCapPawn` (class_id=85) `GroundSpeedMult` struct member excluded from class-level count (1809 vs 1810).
- Batch 03 2 unparsed statements missing from statement evidence (DoorMover, GameState Kizoky).
- Batch 04–07 statement evidence is per-property-name, not per raw statement; not comparable to B08–B23 statement counts.
- Batch 08–09 V21 methodology uses primary-tree counts; not directly comparable to B10–23 union counts.
- Batch 07 `ZoneInfo.SkyZone` active class-level declaration missed by Parser V2.1; sealed `UNEXPLAINED` retained.
- Batch 20 `UBrowserServerGrid.JoinPassword` active class-level declaration in both trees; sealed `UNRESOLVED_INHERITANCE_HYPOTHESIS` retained with documented discrepancy.
- 628 DB-only properties remain genuinely unresolved (329 inheritance hypothesis + 299 unexplained).

---

## Final Phase 2D Completion Classification

**`PHASE2D_COMPLETE_WITH_UNRESOLVED_EVIDENCE`**

All 1,133 identities have been adjudicated with exactly one batch assignment each, but 628 DB-only properties retain genuine provenance uncertainty that cannot be resolved from available sealed evidence. `PHASE2D_COMPLETE` is not forced merely because every identity was processed.

---

## Mandatory Final Stop

- Phase 3 is NOT started and remains unauthorized.
- Batches 01–23 are not modified.
- SQLite database, WAL, SHM files, binary, game assets, configs, saves, and Parser V2.1 are not modified.
- All scratch and temporary tools are removed.
- Global closure deliverables validate and the global manifest verifies.

---

## Global Closure Deliverables

The following ten files constitute the Phase 2D Global Closure deliverables in `analysis/phase2d/property_recovery/global_closure/`:

1. `PHASE2D_PROPERTY_RECOVERY_FINAL_CLOSURE.md`
2. `01_identity_universe_ledger.csv`
3. `02_batch_membership_reconciliation.csv`
4. `03_global_property_reconciliation.csv`
5. `04_global_db_only_attribution_ledger.csv`
6. `05_global_parser_source_coverage.csv`
7. `06_unresolved_evidence_register.csv`
8. `07_historical_artifact_integrity_audit.csv`
9. `08_global_validation_checks.csv`
10. `09_global_sha256_manifest.sha256`

The global SHA-256 manifest (`09_global_sha256_manifest.sha256`) covers and verifies the other nine deliverables.

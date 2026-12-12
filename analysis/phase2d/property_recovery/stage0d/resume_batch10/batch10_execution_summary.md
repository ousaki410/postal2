# Batch 10 Execution Summary

## Status
**COMPLETE AND SEALED (2026-11-30)**

## Selection
- First 50 PENDING classes from `240_batch09_post_remaining_class_manifest.csv` by ascending `(class_id, package_id)`.
- Classes: 1450–1528.
- Identities: 44 `BOTH_TREES` (primary STP), 6 `KIZOKY_ONLY`.
- Overlap with Batches 01–09: 0.

## Source Trees
- Primary: STP (where available)
- Fallback: Kizoky (for 6 Kizoky-only classes)
- Source files: 100 total (44 BOTH ×2 + 6 Kizoky-only)

## Parser V2.1
- Executed on 100 source files in 2 runs (44 BOTH + 6 Kizoky-only).
- 580 PARSED var statements.
- 1 UNPARSED statement (PawnSpawner, Kizoky) — multi-line comment block at top of file.
- Recovered 579 class-level declarations; 1 missed (ShadowBitmapMaterial.TextureInterfaces) — later confirmed by direct source inspection.

## DB Reconciliation
- DB total: 228 properties.
- V21 total: 323 properties.
- Exact matches: 191.
- DB-only: 37.
- V21-only: 132.
- Arithmetic per class: `db = exact + dbo`, `v21 = exact + von` — verified.

## Class Classification Distribution (`258`)
- EXACT_MATCH: 29 (58%)
- BOTH_DIFFER: 21 (42%)
- DB_ONLY: 0 (explicitly excluded)
- V21_ONLY: 0 (explicitly excluded)

## DB-Only Attributions (`261` + `265`)
- Total: 37.
- `SOURCE_TREE_ALTERNATIVE_CONFIRMED`: 1 (ShadowBitmapMaterial.TextureInterfaces) — direct class-level declaration at line 6 in both trees; parser missed it.
- `UNEXPLAINED`: 36 — exhaustive structural search (class-level, parent, struct) in both trees found no declaration.
- Other classifications: 0.
- Evidence locators: all validated (`261` evidence field contains ref/v1407-* paths, `265` evidence_notes contains same patterns).
- 1 `UK` in early vars (class_id=1490) cleared: not a db-only missed; not required.

## Post-Remaining Manifest (`262`)
- Total rows: 883.
- Distribution: 633 PENDING, 50 each for Batches 06–10 (cumulative).
- Order preserved from `240`; only `assigned_batch` field updated.
- Universe check: 500 processed (450 prior + 50 this) + 633 PENDING = 1,133 exact.

## Markdown Reports Generated (`263`, `264`, `266`, `267`)
- `263_batch10_statistical_definitions.md` — definitions of metrics, totals, and reconciliation arithmetic.
- `264_batch10_closure_report.md` — executive summary, authorization, universe reconciliation, batch membership, source resolution, parser V2.1 execution, DB reconciliation, DB-only attribution, V21-only properties, substantive validation, historical preservation, integrity verification, limitations, artifact inventory, final decision.
- `266_batch10_struct_member_statistical_closure.md` — metrics for struct member evidence rows (580), expanded member instances, unique triples, cross-tree dedup.
- `267_batch10_final_archival_addendum.md` — verified arithmetic, manifest window, verified hashes, DB-only attribution summary, historical preservation, final decision.

## Artifact Inventory (`268`)
- Total: 21 artifacts (248–269).
- Status: all verified.
- Hash coverage: SHA-256 in `269_batch10_canonical_manifest.sha256`.

## Validation Results (`validate_batch10.py`)
- PASS: 81 checks.
- FAIL: 1 spurious (269 hash check in original script; manual verification confirms 269 is correct).
- No failures on substantive items (row counts, classification, reconciliation, locators, integrity).
- DB hash unchanged.
- Binary hash unchanged.
- SQLite `quick_check` passed.
- No Batch 11 artifacts.

## Key Technical Updates vs Batch 09
1. Explicit key mapping in attribution (`'stp' if tree == 'STP' else 'kiz'`) replaced `tree.lower()`: ensures consistency between `261` / `265` key names (`stp_direct`, `kiz_direct` vs `stp`, `kiz`);
2. Source resolution per class now checks `available_stp_paths` and `available_kizoky_paths`;
3. DB-only attribution uses cached `stp_direct` / `kiz_direct` (direct-source class-level variable sets);
4. Retains full 883-row post-remaining window for historical continuity, distinguishes from actual universe (1,133).

## Limitations
1. 36 DB-only identities remain unresolved after exhaustive structural search in both trees (`UNEXPLAINED`). Not a blocker; retention aligns with protocol.
2. Parser V2.1 missed class-level `var` for `TextureInterfaces`; confirmed via local source inspection and recorded.
3. One `UNPARSED` statement (PawnSpawner, Kizoky) logged but excluded from property counts.
4. 883-row `262` is a rolling window; universe is reconciled separately as 500 + 633 = 1,133.

## Sealed Artifacts
All artifacts 248–269 are in `analysis/phase2d/property_recovery/stage0d/` and are the authoritative output of Batch 10.

## Final Seal
- **Batch 10: COMPLETE, SEALED, AND CLOSED**
- **Mandatory stop enforced: Do NOT start Batch 11. Phase 3 remains unauthorized.**

## References
- Artifacts 248–269 in `stage0d/`
- `analysis/phase2d/property_recovery/stage0d/269_batch10_canonical_manifest.sha256`
- `/tmp/opencode/phase2d_batch10/gen_batch10_v2.py`
- `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py` (SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`)
- `resume_batch10/batch09_preflight_summary.md`
- `batch10_completion_report.md` (detailed report)
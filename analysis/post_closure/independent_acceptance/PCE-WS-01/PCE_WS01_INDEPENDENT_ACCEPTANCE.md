# PCE-WS-01 Independent Acceptance Audit

**Project:** POSTAL 2 v5100 Reverse Engineering
**Program:** Post-Closure Research
**Audit target:** PCE-WS-01 Phase 2 / Phase 3 Semantic Claim Remapping
**Audit output root:** `analysis/post_closure/independent_acceptance/PCE-WS-01/`
**Audit mode:** Independent, read-only, evidence-first
**Authorization:** Narrow independent acceptance only
**Date:** 2026-12-11
**Overall audit status:** `PASS`

---

## 1. Audit status and method

**Status: `PASS`.**

All sampled and enumerated claims in the declared scope were independently supported by the actual evidence. No material claim in PCE-WS-01 contradicts a primary source, and no critical integrity defect was found.

The audit did not repeat PCE-WS-01's conclusions. It re-read the authoritative register, the Phase 2 matrix, the 55-row reconciliation register, the 75-row errata ledger, the five verification-register CSVs, the WP01/WP02 evidence traces, the four decompiled `.uc` sources used by the cross-ID mappings, the ELF disassembly call sites, and the vtable slot values. It recomputed every reported total from the actual CSV rows and re-hashed every protected and sealed artifact.

`PASS` is not a mechanism-acceptance result. The audit accepts the deliverable's own outcome: traceability improved, no technical mechanism resolved, unresolved relationships retained.

### 1.1 Status rationale

The 10 partially reproduced relationships are partial because the underlying evidence is partial — that is PCE-WS-01's declared finding, not an audit gap. The audit independently reproduced the *partiality label* for each of them. The audit therefore reports `PASS`, not `PARTIAL`: the deliverable's claims are supported; the mapped relationships themselves remain explicitly partial and are not promoted.

### 1.2 Audit deliverable set

| # | File | Rows | Role |
|---:|---|---:|---|
| 1 | `PCE_WS01_INDEPENDENT_ACCEPTANCE.md` | — | This report |
| 2 | `01_ARTIFACT_INTEGRITY.csv` | 8 | PCE-WS-01 file and manifest integrity |
| 3 | `02_GUR_SOURCE_IDENTITY_REVIEW.csv` | 5 | Five target GUR row identities |
| 4 | `03_COLLISION_AND_ABSENT_ID_REVIEW.csv` | 84 | 49 collisions + 15 no-row + 20 absent |
| 5 | `04_SEMANTIC_MAPPING_INDEPENDENT_REVIEW.csv` | 13 | Independent cross-ID relationship review |
| 6 | `05_GUR083_SCHEMA_DEFECT_REVIEW.csv` | 28 | Malformed-row reproduction |
| 7 | `06_MAPPING_COUNT_RECONCILIATION.csv` | 42 | Count and exclusion reconciliation |
| 8 | `07_GOVERNANCE_AND_IMPACT_REVIEW.csv` | 14 | G09, register and closure integrity |
| 9 | `08_AUDIT_VALIDATION.csv` | 43 | Audit validation records |
| 10 | `MANIFEST.sha256` | 9 entries | Covers files 1–9, excludes itself |

---

## 2. Deliverable and manifest integrity

PCE-WS-01 contains exactly nine files: the report, seven CSVs (`01`–`07`), and one manifest.

| Check | Result |
|---|---|
| Nine files present | PASS |
| Manifest entries | 8 |
| Manifest self-exclusion | PASS — `MANIFEST.sha256` is not listed |
| SHA-256 recomputation | PASS — 8/8 |
| CSV headers | PASS — 7/7 match the declared schemas |
| Row widths | PASS — every CSV is width-consistent |
| Unique first-column IDs | PASS — 7/7 |
| Encoding | PASS — UTF-8, LF only, no CRLF |
| Legal enumerations | PASS — status, relation and validation values are all within the allowed sets |
| PCE-WS-01 status projections | PASS — 49/30/13/3/2/1 |
| PCE-WS-01 relation projections | PASS — 49/31/12/4/2 |

The PCE-WS-01 manifest was regenerated after the report's final wording corrections and verifies 8/8 at audit time. This audit writes only under `analysis/post_closure/independent_acceptance/PCE-WS-01/`.

### 2.1 Authoritative source integrity

| Source | Verification | Result |
|---|---|---|
| Global Unresolved Evidence Register | Hash matches sealed readiness manifest entry `d29b3f8a…`; 89 rows, contiguous `GUR-001`–`GUR-089` | PASS |
| Phase 3 closure record | Closure manifest 6/6 | PASS |
| Readiness package | Manifest 11/11 | PASS |
| Conformance package | Manifest 6/6 | PASS |
| PCE-01 triage package | Manifest 7/7 | PASS |
| Phase 2 75-row matrix | 24-entry Phase 2 manifest, 24/24; matrix hash `fec7ca1c…` | PASS |
| Closure-errata ledger | 10-entry errata manifest, 10/10 | PASS |
| Five verification-register CSVs | 5/5 match the hashes recorded in the sealed PCE-WS-01 inventory | PASS |
| Protected baselines (DB, ELF, Parser V2.1, WP03 disassembly) | 4/4 match the project baseline | PASS |

**Limitation:** no pre-PCE-WS-01 sealed manifest covers `analysis/phase3/verification_register/`. Its five files are verified against the hashes recorded inside the sealed PCE-WS-01 package and against their unchanged state during this audit; they are not verified against an older independent seal. This is a provenance limitation, not a detected drift.

---

## 3. Classification crosswalk — `PCE01-FND-01`

The authoritative F1–F6 table was re-read from `PHASE3_GLOBAL_RECONCILIATION_CLOSURE_READINESS.md` lines 352–357 and independently counted from the 89-row register.

| Code | Authoritative label | Count | PCE-01 label | Independent relation |
|---|---|---:|---|---|
| F1 | `RUNTIME_ONLY_NOT_VERIFIABLE` | 13 | `STATIC_RESOLVABLE` | `NOT_EQUIVALENT` |
| F2 | `DECOMPILER_HELPER_AMBIGUITY` | 18 | `RUNTIME_AUTHORIZATION_REQUIRED` | `NOT_EQUIVALENT` |
| F3 | `DATA_OR_ASSET_MISSING` | 7 | `SCOPE_DEFERRED` | `NOT_EQUIVALENT` |
| F4 | `ORDER_RELATION_UNPROVEN` | 26 | `SOURCE_OR_LOCATOR_GAP` | `PARTIALLY_EQUIVALENT` |
| F5 | `HISTORICAL_RECORD_DISCREPANCY` | 20 | `DOCUMENTATION_CONFORMANCE` | `PARTIALLY_EQUIVALENT` |
| F6 | `AUTHORIZATION_LIMIT` | 5 | `NOT_ACTIONABLE` | `PARTIALLY_EQUIVALENT` |
| **Total** | | **89** | | |

- All six authoritative labels, counts and definitions match the source exactly.
- All six PCE-01 labels are preserved as non-authoritative vocabulary; no register row was relabelled.
- The matching counts (13/18/7/26/20/5) are not used as semantic proof.
- The PCE-01 definitions are correctly marked label-derived and not authoritative.
- Three labels are `NOT_EQUIVALENT`; three are only `PARTIALLY_EQUIVALENT`. No ambiguous label is silently promoted to equivalent.

**Result: PASS.**

---

## 4. Five GUR source identities

All five target rows were read directly from the authoritative register. Original IDs, issue text, classification, scope, status and disposition are preserved.

| Target | Original IDs | Issue (authoritative) | Class | Status | Disposition |
|---|---|---|---|---|---|
| `GUR-073` | 49 claims | Same-ID register rows are different claims (ID collision only). | F5 | `UNMAPPED_ID_COLLISION` | `PRESERVED` |
| `GUR-074` | 15 claims | No register row and no alternative mapping. | F5 | `UNMAPPED_NO_REGISTER_ROW` | `PRESERVED` |
| `GUR-075` | `CLM-0047; CLM-0048; CLM-0058..CLM-0075` | Twenty Phase 2 IDs absent from the 55-row register. | F5 | `ABSENT` | `PRESERVED` |
| `GUR-076` | 75 claims vs 55 register rows | Zero exact claim-text matches between matrix and register. | F5 | `PARTIAL` | `PRESERVED` |
| `GUR-083` | 5 CSV files | Register CSVs show row-width/status-column schema defects. | F5 | `NONCONFORMANT_SCHEMA` | `PRESERVED` |

- No row was created, deleted or rewritten.
- The register remains 89 entries and the IDs are contiguous.
- PCE-WS-01's `original_question` fields are exact copies of the register `issue` fields, not paraphrases.

**Result: PASS (5/5).**

---

## 5. GUR-073 — 49 same-ID collisions

The 49 collisions were independently enumerated from the errata ledger and checked on both sides.

| Check | Result |
|---|---|
| Collision count | 49 |
| Both sides read (Phase 2 claim text, Phase 3 same-ID row text) | 49/49 |
| Identical claim text | 0/49 |
| Shared exact source artifact | 0/49 |
| Shared evidence ID | 0/49 |
| Shared source SHA-256 | 0/49 |
| Phase 2 source hash available | 49/49 |
| Phase 3 source hash available | 10/49 (the other 39 same-ID rows carry no evidence ID) |
| Maximum claim-text Jaccard | 0.1000 |
| Median claim-text Jaccard | 0.0000 |
| Independent relation | `NOT_EQUIVALENT` 49/49 |
| Independent mapping status | `ID_COLLISION_UNRESOLVED` 49/49 |

The collision list is:
`CLM-0001`–`CLM-0003`, `CLM-0005`–`CLM-0013`, `CLM-0015`–`CLM-0045`, `CLM-0049`–`CLM-0053`, `CLM-0055`.

The 49 collisions exclude the six non-collision present claims (`CLM-0004`, `CLM-0014`, `CLM-0046`, `CLM-0054`, `CLM-0056`, `CLM-0057`) and the 20 absent IDs. Unique claim coverage is 49 + 20 + 6 = 75.

Representative pairs confirm the finding: `CLM-0001` (Controller.Possess/Pawn.PossessedBy vs player-state persistence at respawn), `CLM-0002` (Pawn.Controller assignment vs SaveGame serialization), `CLM-0030` (P2AmmoInv.HasAmmoFinished vs SaveData satellite serialization), `CLM-0050` (day increment vs PRI destruction order). These are different propositions that share only an ID.

**Result: PASS — 49 collisions reproduced, 0 resolved, 0 accepted as same-ID mappings.**

---

## 6. GUR-074 — 15 no-row claims

The exact 15 no-row claims are:
`CLM-0047`, `CLM-0048`, `CLM-0059`, `CLM-0060`, `CLM-0061`, `CLM-0062`, `CLM-0063`, `CLM-0068`, `CLM-0069`, `CLM-0070`, `CLM-0071`, `CLM-0072`, `CLM-0073`, `CLM-0074`, `CLM-0075`.

| Check | Result |
|---|---|
| Exact no-row list | 15/15 |
| Same-ID register row exists | NO for all 15 |
| Shared exact source artifact with any register row | 0 |
| Cross-ID candidate examined | 15 candidates (one per claim), all rejected |
| Independent mapping status | `NO_SUPPORTED_MAPPING` 15/15 |
| Independent relation | `DEFINITION_UNAVAILABLE` 15/15 |

The 15 rejected candidates are grounded in materially different propositions: PostLoadGame restoration vs save-slot restoration (`CLM-0047`), TravelPostAccept inventory restore vs save-slot restoration (`CLM-0048`), StartMatch flag writes vs save dispatch (`CLM-0059`–`CLM-0061`), PlayDying `bPlayedDeath` vs Pawn.Destroyed/PawnDied (`CLM-0062`, `CLM-0063`), cross-session death/respawn/save ordering vs save-request boundary (`CLM-0068`, `CLM-0069`), OwnedPickup transfer vs actor-destroy dispatch (`CLM-0070`, `CLM-0071`), Telepad/SendPlayerTo/SetDay travel mechanics vs save-slot priority (`CLM-0072`–`CLM-0074`), and WeaponPickup consumption vs RemovePRI (`CLM-0075`). None shares a locator or evidence ID with the candidate register row.

**Result: PASS — 15 no-row claims reproduced; no candidate met the evidence standard.**

---

## 7. GUR-075 — 20 absent IDs

The exact 20 absent IDs are:
`CLM-0047`, `CLM-0048`, `CLM-0058`, `CLM-0059`, `CLM-0060`, `CLM-0061`, `CLM-0062`, `CLM-0063`, `CLM-0064`, `CLM-0065`, `CLM-0066`, `CLM-0067`, `CLM-0068`, `CLM-0069`, `CLM-0070`, `CLM-0071`, `CLM-0072`, `CLM-0073`, `CLM-0074`, `CLM-0075`.

| Check | Result |
|---|---|
| Exact absent-ID set | 20/20 |
| IDs inserted into the 55-row register | NO |
| 15 no-supported rows | YES |
| 4 partial cross-ID relationships | `CLM-0058`→`CLM-0002`, `CLM-0064`→`CLM-0051`, `CLM-0065`→`CLM-0051`, `CLM-0066`→`CLM-0008` |
| 1 ambiguous relationship | `CLM-0067`→`CLM-0008` |
| Independent status counts | 15 `NO_SUPPORTED_MAPPING`, 4 `PARTIALLY_MAPPED`, 1 `AMBIGUOUS` |

The 20 absent IDs split into 15 no-row claims plus 5 claims that have cross-ID treatment: `CLM-0058` (historically `MAPPED`, downgraded to evidence-level partial) and `CLM-0064`–`CLM-0067` (historically partial, 3 retained and 1 downgraded to ambiguous). The absent IDs were not inserted into any historical register.

**Result: PASS — exact 20-ID set; 15/4/1 split reproduced; no insertion.**

---

## 8. GUR-076 — 13 cross-ID relationships

All 13 relationships were independently reviewed against the actual claim texts and seven evidence sources.

| # | Mapping | Relationship | Independent status | Evidence | Reproduction |
|---:|---|---|---|---|---|
| 1 | `CLM-0004`→`CLM-0050` | `EQUIVALENT` | `SEMANTIC_MAPPING_CONFIRMED` | E039 | Fully |
| 2 | `CLM-0004`→`CLM-0052` | `PARTIALLY_EQUIVALENT` | `PARTIALLY_MAPPED` | E040 | Partially |
| 3 | `CLM-0014`→`CLM-0050` | `EQUIVALENT` | `SEMANTIC_MAPPING_CONFIRMED` | E039 | Fully |
| 4 | `CLM-0014`→`CLM-0052` | `PARTIALLY_EQUIVALENT` | `PARTIALLY_MAPPED` | E040 | Partially |
| 5 | `CLM-0046`→`CLM-0046` | `EQUIVALENT` | `PARTIALLY_MAPPED` | E010 | Partially |
| 6 | `CLM-0054`→`CLM-0049` | `EQUIVALENT` | `SEMANTIC_MAPPING_CONFIRMED` | E028 | Fully |
| 7 | `CLM-0056`→`CLM-0002` | `PARTIALLY_EQUIVALENT` | `PARTIALLY_MAPPED` | E002 | Partially |
| 8 | `CLM-0057`→`CLM-0002` | `PARTIALLY_EQUIVALENT` | `PARTIALLY_MAPPED` | E002 | Partially |
| 9 | `CLM-0058`→`CLM-0002` | `PARTIALLY_EQUIVALENT` | `PARTIALLY_MAPPED` | E002 | Partially |
| 10 | `CLM-0064`→`CLM-0051` | `PARTIALLY_EQUIVALENT` | `PARTIALLY_MAPPED` | E024 | Partially |
| 11 | `CLM-0065`→`CLM-0051` | `PARTIALLY_EQUIVALENT` | `PARTIALLY_MAPPED` | E024 | Partially |
| 12 | `CLM-0066`→`CLM-0008` | `PARTIALLY_EQUIVALENT` | `PARTIALLY_MAPPED` | E008 | Partially |
| 13 | `CLM-0067`→`CLM-0008` | `AMBIGUOUS` | `AMBIGUOUS` | E008 | Partially |

**Totals:** 3 `SEMANTIC_MAPPING_CONFIRMED`, 9 `PARTIALLY_MAPPED` (8 `PARTIALLY_EQUIVALENT` + 1 `EQUIVALENT`-with-partial-evidence), 1 `AMBIGUOUS`. The 13 rows cover 11 unique Phase 2 claims because `CLM-0004` and `CLM-0014` each have two relationships.

### 8.1 Direct evidence inspection

| Evidence | Source | Verification |
|---|---|---|
| `P3-WP01-E002` | `ACTION_SaveGame/InitActionFor.uc` | SHA-256 `2a41e0f4…` matches; slot 0→`TryAutoSave`, slot 1→`TryQuickSave`, other→`TryCheckpointSave` |
| `P3-WP01-E008` | ELF `UGameEngine::Exec` | `0x81d5b40` loads `[vtable+0xe0]`; vtable `0x847cca8+0xe0 = 0x81d6420` (`UGameEngine::SaveGame`); `0x81d5b55` calls it |
| `P3-WP02-E008` (supporting context; not one of the seven mapping evidence IDs) | ELF `ULevel::SpawnActor` | `0x81f27ee` calls `[eax+0x110]`; AActor vtable `0x846fd88+0x110 = 0x846fe98` = `0x81eb140` (`AActor::PostBeginPlay`) |
| `P3-WP02-E010` | ELF `ULevel` constructor | `0x81f881f` calls `0x81f20a0` (`ULevel::SpawnActor`) |
| `P3-WP02-E024` | ELF `AActor::Destroy` | `0x818c2b0`; `FArray::Remove` at `0x818c2ff`, `KTermActorKarma` at `0x818c3cb`, `UObject::Destroy` at `0x818c3d3`; no `ProcessEvent` call observed |
| `P3-WP02-E028` | `Pawn/Destroyed.uc` | SHA-256 `5a913ebe…` matches; line 22 `Controller.PawnDied(self)`; non-authority early return; line 52 `super.Destroyed()` |
| `P3-WP02-E039` | `PlayerReplicationInfo/Destroyed.uc` | SHA-256 `58797fc7…` matches; lines 16–18 `GRI.RemovePRI(self)` before `super.Destroyed()` |
| `P3-WP02-E040` | `GameReplicationInfo/RemovePRI.uc` | SHA-256 `29a55052…` matches; linear search, not-found log, `PRIArray.Remove(i,1)` |

### 8.2 Contested treatments

- **`CLM-0046`:** the claim text is semantically `EQUIVALENT`, but E010 proves only a native `ULevel::SpawnActor` call from the constructor, not the script intrinsic bridge. `EQUIVALENT` relation with `PARTIALLY_MAPPED` status is correct. The same-ID row remains `UNRESOLVED`.
- **`CLM-0067`:** the Phase 2 claim concerns save-file format and deserialization/restoration; the register row concerns byte-range restoration and POST_TICK FILE_SAVE undo. E008 is only a request-to-`SaveGame` edge. `AMBIGUOUS` is correct under both `GUR-075` and `GUR-076`; no evidence supports a format/deserialization mapping.

**Result: PASS — 13/13 relationships independently reproduced; 3 fully, 10 partially.**

---

## 9. GUR-083 — 28-row schema defect reproduction

All five verification-register CSVs were re-audited row by row. The 28 malformed data rows reproduce exactly.

| File | Data rows | Malformed | Defect type |
|---|---:|---:|---|
| `PHASE3_DEPENDENCY_STATUS.csv` | 43 | 1 | Unquoted commas: `D16` width 11 vs header 9 |
| `PHASE3_EVIDENCE_CHANGELOG.csv` | 11 | 11 | Missing `notes` header column; row widths 13/15 and one truncated row width 9 vs header 12 |
| `PHASE3_PHASE2_CLAIM_RECONCILIATION.csv` | 55 | 3 | Unquoted commas: `CLM-0049` 13/10, `CLM-0051` 12/10, `CLM-0052` 13/10 |
| `PHASE3_REMAINING_UNRESOLVED.csv` | 32 | 2 | Unquoted commas: `U31`, `U32` width 8 vs header 7 |
| `PHASE3_VERIFICATION_MASTER_REGISTER.csv` | 24 | 11 | Unquoted commas/truncation: 6 rows width 14, 4 rows width 16, 1 row width 17 vs header 15 |
| **Total** | **165** | **28** | |

The per-row evidence is in `05_GUR083_SCHEMA_DEFECT_REVIEW.csv` with source file, CSV line, data row, expected width, actual width, defect type and reproducibility. The source CSVs were not repaired or edited. The three malformed reconciliation rows used by mappings (`CLM-0049`, `CLM-0051`, `CLM-0052`) retain readable core fields; trailing notes are fragmented, and that limitation is recorded.

**Result: PASS — 28/28 malformed rows reproduced; 0 source edits.**

---

## 10. Mapping count reconciliation — 98 rows / 75 claims

Every reported total was recomputed from the actual CSV rows (`06_MAPPING_COUNT_RECONCILIATION.csv`, 42 checks, 0 mismatches).

### 10.1 Mapping table

| Status | Count |
|---|---:|
| `ID_COLLISION_UNRESOLVED` | 49 |
| `NO_SUPPORTED_MAPPING` | 30 |
| `PARTIALLY_MAPPED` | 13 |
| `SEMANTIC_MAPPING_CONFIRMED` | 3 |
| `AMBIGUOUS` | 2 |
| `OUT_OF_SCOPE` | 1 |
| **Total** | **98** |

| Relation | Count |
|---|---:|
| `NOT_EQUIVALENT` | 49 |
| `DEFINITION_UNAVAILABLE` | 31 |
| `PARTIALLY_EQUIVALENT` | 12 |
| `EQUIVALENT` | 4 |
| `AMBIGUOUS` | 2 |

| Target | Rows | Unique Phase 2 claims |
|---|---:|---:|
| `GUR-073` | 49 | 49 |
| `GUR-074` | 15 | 15 |
| `GUR-075` | 20 | 20 |
| `GUR-076` | 13 | 11 |
| `GUR-083` | 1 | 0 |
| **Unique coverage** | | **75** |

The 13 `PARTIALLY_MAPPED` rows cover 9 unique claims: the 7 historical partial claims plus `CLM-0004` and `CLM-0014`, each of which also has a confirmed relationship. The 98 rows are target-specific records, not 98 distinct claims: 15 no-row claims appear under both `GUR-074` and `GUR-075`, and 5 absent claims with cross-ID support appear under both `GUR-075` and `GUR-076`.

### 10.2 Historical candidate reconciliation

| Historical cohort | Count | Independent outcome |
|---|---:|---|
| Historical candidates | 11 | 3 confirmed, 7 partial, 1 ambiguous |
| Historical `MAPPED` | 6 | 3 remain confirmed (`CLM-0004`, `CLM-0014`, `CLM-0054`); 3 downgraded to evidence-level partial (`CLM-0056`, `CLM-0057`, `CLM-0058`) |
| Historical `PARTIALLY_MAPPED` | 5 | 4 retained (`CLM-0046`, `CLM-0064`, `CLM-0065`, `CLM-0066`); 1 downgraded to ambiguous (`CLM-0067`) |

The historical errata dispositions also reproduce exactly: 49 `UNMAPPED_ID_COLLISION`, 15 `UNMAPPED_NO_REGISTER_ROW`, 6 `MAPPED`, 5 `PARTIALLY_MAPPED`; register-row presence 55 YES / 20 NO; 0 exact text matches.

### 10.3 Planning-projection note

The earlier plan projected 14 `PARTIALLY_MAPPED` and 1 `AMBIGUOUS`, with 14 `PARTIALLY_EQUIVALENT`, 3 `EQUIVALENT` and 1 `AMBIGUOUS` relation. The evidence-based ledger does not adopt those figures: `CLM-0046` is semantically `EQUIVALENT` to its same-ID row (partial evidence keeps the status `PARTIALLY_MAPPED`), and `CLM-0067` is `AMBIGUOUS` under both `GUR-075` and `GUR-076`. The resulting counts are 13/2 and 12/4/2. This is a deliberate evidence-level correction, not count drift.

**Result: PASS — 98/75 and every status/relation count reproduced.**

---

## 11. Exclusion count definition — 66

The 66 exclusions in `05_MAPPING_EXCLUSIONS_AND_LIMITATIONS.csv` are exactly:

- **49 same-ID collision entries** — every collision candidate was rejected as a same-ID mapping.
- **17 cross-ID alternatives** — all 15 no-row claims plus 2 collision claims with additional cross-ID attempts (`CLM-0053`, `CLM-0055`).

So 66 = 49 + 17, with no unlike statistical units added.

The 15 no-row claims are **not** a separate additive unit: they are inside the 17 cross-ID alternatives (one rejected candidate each). The audit confirms that each of the 15 has exactly one examined cross-ID candidate and that each rejection is grounded in a materially different proposition, not merely a different ID. The 17 cross-ID alternatives do not include the 13 accepted/partial relationships; those are in `03` and `04`.

**Result: PASS — definition exact; no double counting.**

---

## 12. Validation record reconciliation — 22 records

`06_MAPPING_VALIDATION.csv` contains 22 records:

- **13 mapping-level records** (`VAL-M-001`–`VAL-M-013`), one per cross-ID relationship.
- **9 aggregate/integrity records** (`VAL-A-001`–`VAL-A-009`): `AGG-073`, `AGG-074`, `AGG-075`, `AGG-076`, `AGG-083`, `AGG-089`, `AGG-G09`, `AGG-SEAL`, `AGG-PROT`.

| Result | Mapping-level | Aggregate | Total |
|---|---:|---:|---:|
| `PASS` | 3 | 7 | 10 |
| `PARTIAL` | 10 | 2 | 12 |
| `FAIL` | 0 | 0 | 0 |
| `NOT_VERIFIABLE` | 0 | 0 | 0 |
| **Total** | **13** | **9** | **22** |

The 22 count is not a mapping count. The 13 mapping-level results match the audit's independent reproduction exactly: 3 `PASS` (fully reproduced) and 10 `PARTIAL` (partially reproduced). The 9 aggregate records cover the five target GURs, the 89-entry register, G09, sealed manifests and protected baselines; they are integrity checks, not claim mappings.

**Result: PASS — 22 = 13 + 9; results match independent reproduction.**

---

## 13. G09 impact, register impact and Phase 3 governance

| Governance item | Observed | Result |
|---|---|---|
| G09 status | `PARTIAL` | Unchanged |
| Normalized gate summary | 9 `PASS` / 1 `PARTIAL` / 0 `FAIL` / 0 `NOT_VERIFIABLE` | Unchanged |
| 89-entry register | 89 entries; contiguous `GUR-001`–`GUR-089`; hash matches sealed readiness manifest | Unchanged |
| Target statuses | `GUR-073` `UNMAPPED_ID_COLLISION`; `GUR-074` `UNMAPPED_NO_REGISTER_ROW`; `GUR-075` `ABSENT`; `GUR-076` `PARTIAL`; `GUR-083` `NONCONFORMANT_SCHEMA` | Unchanged |
| Original unresolved items deleted | 0 | None |
| New GUR entries created | 0 | None |
| Technical mechanism claimed resolved | 0; all `mechanism_change = NONE` | None |
| Phase 3 closure | `P3-AC-2026-12-10` effective, `ADMINISTRATIVE_CLOSURE_RECORDED` | Unchanged |
| WP01–WP03 | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | Unchanged |
| WP04 | `PARTIAL` | Unchanged |
| Formal research completeness | `PARTIAL` | Unchanged |
| Protected baselines | 4/4 match | PASS |

PCE-WS-01 improves **traceability and provenance**: it enumerates collisions, no-row claims and absent IDs, records 13 cross-ID relationships, and documents the schema defects. It does **not** resolve a technical mechanism, does not repair a register row, and does not make any target closure-eligible. The distinction is explicit in `07_TARGET_IMPACT_AND_DISPOSITION.csv`, where every target is `NOT_ELIGIBLE_UNDER_CURRENT_AUTHORIZATION` and every `mechanism_change` is `NONE`.

**Result: PASS — G09 not promoted; register and closure intact.**

---

## 14. New FAILs and audit limitations

**New FAILs: 0.**
**New integrity defects: 0.**

The audit's `08_AUDIT_VALIDATION.csv` contains 43 validation records, all `PASS`. Limitations are recorded, not converted into failures:

1. **Verification-register baseline:** the five CSVs have no older sealed manifest; their baseline is the hash recorded in the sealed PCE-WS-01 package. No drift was observed during the audit.
2. **P3 evidence coverage in collisions:** 39 of 49 same-ID register rows carry no evidence ID, so the source-hash comparison on the P3 side is vacuous for those rows. The P2 side was hashable for all 49; no P2/P3 shared hash exists in any of the 10 comparable pairs.
3. **Phase 2 locators:** most Phase 2 collision rows use `SEE_TRACE_LEDGER` or `NOT_VERIFIABLE` in the matrix; the errata ledger supplies concrete paths for the comparison. The 49 `NOT_EQUIVALENT` conclusions rest on claim meaning, locators, evidence IDs and hashes, not on a full line-by-line semantic proof of every possible relation.
4. **GUR-083 source defects:** 28 malformed rows limit column-level reading of the verification register. Core fields used by the mappings are readable; the defect is recorded, not repaired.
5. **Runtime and `.usa`:** no runtime, `.usa`, fresh UELib extraction or CFG reconstruction was used; no such claim is made.

---

## 15. Recommended next bounded workstream

**Primary recommendation: `PCE-WS-02` — Native Helper Token and Decompiler Reconstruction Mapping**, under a fresh static-extraction authorization.

Rationale:
- It is the next candidate in the PCE-01 triage sequence and does not require editing any historical register.
- It targets 11 of the 18 F2 `DECOMPILER_HELPER_AMBIGUITY` rows, which the current audit leaves untouched.
- It is bounded: 11 GUR rows (`GUR-019`, `GUR-022`, `GUR-025`, `GUR-029`, `GUR-036`, `GUR-056`, `GUR-057`, `GUR-061`, `GUR-062`, `GUR-066`, `GUR-086`) and explicit stop conditions for irreducible token families.
- It requires **separate authorization** for fresh static decompiler/native extraction; it must not touch `.usa`, run the game, or modify Parser V2.1, the importer or original assets.

**Parallel administrative recommendation:** a separate, bounded **register-annotation/schema-errata** action, also under separate authorization, to (a) add or explicitly annotate the 20 absent IDs, (b) record the 49 collision dispositions as non-equivalent without renumbering, and (c) repair the 28 schema defects in derivative copies only. This action is governance work, not mechanism research, and should not be bundled with PCE-WS-02.

**Do not** promote G09, reopen Phase 3, create WP05/Phase 3.3, or convert any unresolved row to resolved on the strength of PCE-WS-01 alone.

---

## 16. Final acceptance statement

PCE-WS-01 is accepted as a traceability and provenance deliverable under the declared authorization.

- Five target GURs: independently located and reproduced.
- 49 same-ID collisions: reproduced; 0 resolved; 0 same-ID mappings accepted.
- 15 no-row claims: reproduced; 0 supported mappings.
- 20 absent IDs: reproduced; not inserted.
- 13 cross-ID relationships: 3 confirmed, 9 partial-status, 1 ambiguous; 3 fully reproduced, 10 partially reproduced.
- 28 schema defects: reproduced; not repaired.
- 98 mapping rows / 75 unique claims: reconciled.
- 66 exclusions: 49 + 17, no double counting.
- 22 validation records: 13 mapping + 9 aggregate.
- G09 remains `PARTIAL`; the 89-entry register is unchanged; Phase 3 remains administratively closed; WP04 remains `PARTIAL`.
- No technical mechanism is claimed resolved.

**Overall audit status: `PASS`.**

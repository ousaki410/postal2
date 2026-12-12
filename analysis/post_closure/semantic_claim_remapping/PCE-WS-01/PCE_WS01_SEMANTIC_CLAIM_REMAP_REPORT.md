# PCE-WS-01 — Phase 2 / Phase 3 Semantic Claim Remapping Report

**Workstream:** `PCE-WS-01` — Phase 2 / Phase 3 Semantic Claim Remapping  
**Output root:** `analysis/post_closure/semantic_claim_remapping/PCE-WS-01/`  
**Final outcome:** `REMAP_COMPLETE_WITH_UNRESOLVED_RELATIONSHIPS`  
**Phase 3 closure:** `P3-AC-2026-12-10` remains effective and immutable.  
**Phase 3 effective statuses:** WP01–WP03 `CLOSED_WITH_UNRESOLVED_EVIDENCE`; WP04 `PARTIAL`; formal completeness `PARTIAL`; G09 `PARTIAL`.

---

## 1. Authorization, scope and stop conditions

### 1.1 Authorization

This workstream was recommended by the Post-Closure Unresolved Evidence Triage (PCE-01) as `PCE-WS-01` under decision `READY_TO_PROPOSE_NEXT_WORKSTREAM`, with candidate authorization status `FRESH_STATIC_CHARTER_REQUIRED`. The task prompt is the operative authorization for this execution. The work was performed as read-only analysis plus additive derivative artifacts under the new output root. No Phase 2 or Phase 3 source record was edited, relabelled, renumbered, merged or deleted.

### 1.2 In scope

- The five selected global unresolved evidence rows: `GUR-073`, `GUR-074`, `GUR-075`, `GUR-076`, `GUR-083`.
- The 75-row Phase 2 Final Claim Evidence Matrix.
- The 55-row Phase 3 / Phase 2 claim reconciliation register.
- The 75-row closure-errata semantic-mapping ledger.
- The cross-phase traceability review and claim-traceability crosswalk.
- The WP01 and WP02 evidence-traceability registers.
- Existing read-only static artifacts needed to reproduce the cited evidence locators: decompiled `.uc` files, the existing full ELF disassembly, and the ELF vtable/rodata at the cited addresses.

### 1.3 Prohibited and not performed

- No edit to Phase 2 or Phase 3 reports, claim registers, unresolved registers, manifests, databases, ELF, Parser V2.1, disassembly or assets.
- No reading or modification of any `.usa` file.
- No game or runtime execution.
- No fresh UELib extraction.
- No out-of-scope CFG reconstruction.
- No reopening of Phase 3, no WP05, no Phase 3.3, no status change.
- No claim of technical mechanism resolution.

### 1.4 Work items

- **Work Item A:** investigate `PCE01-FND-01`, the task-label versus authoritative-label discrepancy, term by term, and preserve all authoritative labels.
- **Work Item B:** inventory only the five target GURs, preserving original IDs, text, classification and status.
- **Work Item C:** produce the semantic mapping, collision/gap review, exclusion ledger, independent validation and impact assessment, while keeping the historical findings visible.

### 1.5 Stop conditions

The work was to stop and record `AMBIGUOUS` or `UNMAPPED` rather than infer equivalence when claim meaning, locator or evidence could not be established. It was also to stop if a protected record would need editing, if the 75/55/20/49/15/6/5 counts could not be reconciled, or if a mapping required runtime, `.usa`, fresh UELib extraction or out-of-scope CFG work. None of those hard stops was triggered.

---

## 2. Source inventory and provenance

### 2.1 Primary sources

| Source | Role | SHA-256 |
|---|---|---|
| `analysis/phase3/global_reconciliation_closure_readiness/06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` | Authoritative 89-entry register | `d29b3f8a2ef2e90a9279f12ab2ce26e1a68d9f2edbb88500db33068c4ece740b` |
| `analysis/phase3/global_reconciliation_closure_readiness/PHASE3_GLOBAL_RECONCILIATION_CLOSURE_READINESS.md` | F1–F6 meaning lines | `f0baea7ad376325b241180c75932b704d345324b37e09abf3e6c070f1983f05e` |
| `analysis/phase3/global_reconciliation_closure_readiness/03_CLAIM_TRACEABILITY_CROSSWALK.csv` | Phase 2/Phase 3 crosswalk | `0b984bde0f50c6f4917a0d16bd9891f39681fd40d7351249767abef337b42874` |
| `analysis/phase3/global_reconciliation_closure_readiness/07_CROSS_PHASE_TRACEABILITY_REVIEW.csv` | CP-01–CP-04 historical counts | `a6cd4aca6fa367c320e1455583bf59a66385d904be3815087c788d970c41c05c` |
| `analysis/phase3/verification_register/PHASE3_PHASE2_CLAIM_RECONCILIATION.csv` | 55-row Phase 3 register | `af4f15ade3c8eccbf51154ea5292124e021b9f16770a463faa784f61f426ab88` |
| `analysis/phase3/closure_errata/04_PHASE2_CLAIM_SEMANTIC_MAPPING.csv` | 75-row historical disposition ledger | `286931160b4bbe4065874dcc7d8bec32c3ee2974c57ff7ff926389fc392493a7` |
| `analysis/phase2_final_architecture/16_FINAL_CLAIM_EVIDENCE_MATRIX.csv` | 75 Phase 2 claims | `fec7ca1ca3ed3b47997a581646abe8552f51957c528df93e2a2552ae6869d7e5` |

Full per-file hashes for the five verification-register CSVs and the WP01/WP02 evidence registers are recorded in `02_TARGET_GUR_SOURCE_INVENTORY.csv`; evidence IDs and locators are recorded in `03_SEMANTIC_CLAIM_MAPPING.csv`.

### 2.2 Target GUR rows

The five target rows were read directly from the authoritative register. Their original IDs, issue text, classification and status were preserved:

| ID | Original IDs | Issue | Status |
|---|---|---|---|
| `GUR-073` | `49 claims` | Same-ID register rows are different claims (ID collision only). | `UNMAPPED_ID_COLLISION` |
| `GUR-074` | `15 claims` | No register row and no alternative mapping. | `UNMAPPED_NO_REGISTER_ROW` |
| `GUR-075` | `CLM-0047; CLM-0048; CLM-0058..CLM-0075` | Twenty Phase 2 IDs absent from the 55-row register. | `ABSENT` |
| `GUR-076` | `75 claims vs 55 register rows` | Zero exact claim-text matches between matrix and register. | `PARTIAL` |
| `GUR-083` | `5 CSV files` | Register CSVs show row-width/status-column schema defects. | `NONCONFORMANT_SCHEMA` |

All five are `F5 HISTORICAL_RECORD_DISCREPANCY`, `TRACEABILITY`-blocking except `GUR-083` (`REPORTING`), and all retain `PRESERVED` as their register disposition. None is a Phase 2 claim; `GUR-073`–`GUR-076` are aggregate traceability findings, and `GUR-083` is a schema finding.

### 2.3 Locator and source limitations

No target GUR row or 55-row register row was `SOURCE_NOT_LOCATED` at the row level. However, three Phase 2 claims have no source path in the closure-errata locator field (`CLM-0064`, `CLM-0065`, `CLM-0068`; the field is `—`). Those claims remain in the ledger with explicit `PHASE2_LOCATOR_NOT_AVAILABLE` limitations; no source content was inferred.

The GUR-083 target covers five CSVs. A direct row-width audit found **28 malformed data rows** across the five files. The earlier PCE-01 working note recorded 27; the direct PCE-WS-01 audit reproduced 28 because all 11 rows of `PHASE3_EVIDENCE_CHANGELOG.csv` are width-nonconformant (the earlier note counted 10). This is a derivative correction, not a source edit.

| File | Data rows | Malformed | Examples |
|---|---:|---:|---|
| `PHASE3_DEPENDENCY_STATUS.csv` | 43 | 1 | `D16` width 11 vs header 9 |
| `PHASE3_EVIDENCE_CHANGELOG.csv` | 11 | 11 | widths 13/15/9 vs header 12 |
| `PHASE3_PHASE2_CLAIM_RECONCILIATION.csv` | 55 | 3 | `CLM-0049` 13/10; `CLM-0051` 12/10; `CLM-0052` 13/10 |
| `PHASE3_REMAINING_UNRESOLVED.csv` | 32 | 2 | `U31`, `U32` width 8 vs header 7 |
| `PHASE3_VERIFICATION_MASTER_REGISTER.csv` | 24 | 11 | widths 14/16/17 vs header 15 |
| **Total** | **165** | **28** | |

The three malformed reconciliation rows are all used by the mapping (`CLM-0049` in a confirmed mapping; `CLM-0051` and `CLM-0052` in partial mappings). Their core fields (ID, claim text, evidence ID) are readable, but trailing notes are fragmented. This is recorded as a limitation, not repaired.

---

## 3. Work Item A — `PCE01-FND-01` classification finding

The task-supplied six-label taxonomy and the authoritative register taxonomy have matching counts but different meanings. The authoritative labels were preserved; no register item was relabelled.

| Code | Count | Authoritative label | Authoritative definition | PCE-01 task label | Term-by-term relation | Finding |
|---|---:|---|---|---|---|---|
| F1 | 13 | `RUNTIME_ONLY_NOT_VERIFIABLE` | Requires authorized runtime observation. | `STATIC_RESOLVABLE` | `NOT_EQUIVALENT` | Semantics are inverted: runtime-only is not statically resolvable. |
| F2 | 18 | `DECOMPILER_HELPER_AMBIGUITY` | Helper token/predicate identity is unresolved. | `RUNTIME_AUTHORIZATION_REQUIRED` | `NOT_EQUIVALENT` | Different referent: helper ambiguity is not runtime authorization. |
| F3 | 7 | `DATA_OR_ASSET_MISSING` | Property, name-table, map or inventory data is missing. | `SCOPE_DEFERRED` | `NOT_EQUIVALENT` | Missing data/assets is not scope deferral. |
| F4 | 26 | `ORDER_RELATION_UNPROVEN` | Ordering, identity, membership or conservation is unproven. | `SOURCE_OR_LOCATOR_GAP` | `PARTIALLY_EQUIVALENT` | A locator gap can contribute to an unproven order relation, but is not its full meaning. |
| F5 | 20 | `HISTORICAL_RECORD_DISCREPANCY` | Historical counts, overclaims, manifests or mapping are inconsistent. | `DOCUMENTATION_CONFORMANCE` | `PARTIALLY_EQUIVALENT` | Both are documentation-facing; a historical discrepancy is narrower than a conformance programme. |
| F6 | 5 | `AUTHORIZATION_LIMIT` | Requires separate authorization (save files, WP05, etc.). | `NOT_ACTIONABLE` | `PARTIALLY_EQUIVALENT` | An authorization limit makes an item non-actionable under current authority, but does not make it generally non-actionable. |

**Disposition:** `PCE01-FND-01` remains open as a governance finding. The authoritative labels and codes are used throughout `01`–`07`. The count match (13/18/7/26/20/5, total 89) is not treated as semantic proof; three labels are `NOT_EQUIVALENT` and three are only `PARTIALLY_EQUIVALENT`.

---

## 4. The five target GUR questions

| ID | Exact register question | PCE-WS-01 result |
|---|---|---|
| `GUR-073` | Same-ID register rows are different claims (ID collision only). | 49 same-ID collisions reproduced. All 49 relationships are `NOT_EQUIVALENT`; none is accepted as a same-ID mapping. The 49 IDs remain unresolved. |
| `GUR-074` | No register row and no alternative mapping. | 15 no-row claims reproduced. No same-ID row exists; no cross-ID candidate met the evidence test. All 15 are `NO_SUPPORTED_MAPPING`; absence is not falsity. |
| `GUR-075` | Twenty Phase 2 IDs absent from the 55-row register. | The exact 20-ID list was reproduced. 15 have no supported mapping; 4 have partial cross-ID evidence; 1 is ambiguous. No register row was created. |
| `GUR-076` | Zero exact claim-text matches between matrix and register. | 0 exact text matches reproduced. 13 cross-ID relationships over 11 claims were examined: 3 confirmed, 9 partial-status (8 partial relation plus 1 equivalent-meaning/partial-evidence), 1 ambiguous. |
| `GUR-083` | Register CSVs show row-width/status-column schema defects. | 5/5 CSVs reproduce defects; 28 malformed data rows. Detection only; no source CSV was repaired or re-registered. |

The original register statuses remain: `UNMAPPED_ID_COLLISION`, `UNMAPPED_NO_REGISTER_ROW`, `ABSENT`, `PARTIAL`, `NONCONFORMANT_SCHEMA`. No status was upgraded or downgraded in the register.

---

## 5. Phase 2 candidates and count reconciliation

### 5.1 Exact partition

The headline historical counts are not mutually exclusive or additive when listed together. The following partition is exact:

| Population | Count | Composition |
|---|---:|---|
| Phase 2 claims | 75 | 49 collision claims + 15 no-row/no-cross claims + 3 confirmed + 7 partial + 1 ambiguous |
| Present in register | 55 | 49 collisions + 3 confirmed + 3 partial |
| Absent from register | 20 | 15 no-row/no-cross + 4 partial + 1 ambiguous |
| Historical `MAPPED` | 6 | 3 confirmed + 3 downgraded to partial |
| Historical `PARTIALLY_MAPPED` | 5 | 4 retained partial + 1 downgraded to ambiguous |
| Exact claim-text matches | 0 | Zero across the 75×55 comparison |

The 15 no-row claims are a subset of the 20 absent IDs. The 49 collision claims are a subset of the 55 present rows. The historical 6 `MAPPED` and 5 `PARTIALLY_MAPPED` dispositions are the 11 candidate claims, not 11 additional claims.

### 5.2 Historical candidate dispositions

| Phase 2 claim | Historical disposition | PCE-WS-01 disposition | Mapping row(s) | Basis |
|---|---|---|---|---|
| `CLM-0004` | `MAPPED` | Confirmed | `WS01-M-085` → `CLM-0050`; partial `WS01-M-086` → `CLM-0052` | Claim text + locator + E039/E040 |
| `CLM-0014` | `MAPPED` | Confirmed | `WS01-M-087` → `CLM-0050`; partial `WS01-M-088` → `CLM-0052` | Claim text + locator + E039/E040 |
| `CLM-0054` | `MAPPED` | Confirmed | `WS01-M-090` → `CLM-0049` | Claim text + locator + E028 |
| `CLM-0056` | `MAPPED` | Downgraded to partial | `WS01-M-091` → `CLM-0002` | E002 evidence only; register row text differs |
| `CLM-0057` | `MAPPED` | Downgraded to partial | `WS01-M-092` → `CLM-0002` | E002 evidence only; register row text differs |
| `CLM-0058` | `MAPPED` | Downgraded to partial | `WS01-M-093` → `CLM-0002` | E002 evidence only; no same-ID row |
| `CLM-0046` | `PARTIALLY_MAPPED` | Retained partial | `WS01-M-089` → `CLM-0046` | Same-ID semantic match; E010 does not prove the bridge |
| `CLM-0064` | `PARTIALLY_MAPPED` | Retained partial | `WS01-M-094` → `CLM-0051` | E024 narrows the boundary; timing unresolved |
| `CLM-0065` | `PARTIALLY_MAPPED` | Retained partial | `WS01-M-095` → `CLM-0051` | E024 narrows the boundary; full path unresolved |
| `CLM-0066` | `PARTIALLY_MAPPED` | Retained partial | `WS01-M-096` → `CLM-0008` | E008 is a request-to-SaveGame edge only |
| `CLM-0067` | `PARTIALLY_MAPPED` | Downgraded to ambiguous | `WS01-M-097` → `CLM-0008` | E008 does not address format/deserialization |

**Validation outcome for the 11 historical candidates:** 3 confirmed, 7 partial, 1 ambiguous. The 6 historical `MAPPED` dispositions are therefore 3 confirmed and 3 not confirmed as full semantic mappings. The 5 historical `PARTIALLY_MAPPED` dispositions are 4 retained and 1 downgraded.

---

## 6. Mapping results

### 6.1 Ledger shape

`03_SEMANTIC_CLAIM_MAPPING.csv` contains **98 target-specific mapping rows** covering all **75 unique Phase 2 claims** and all five target GURs. The rows are not 98 distinct claims: 15 no-row claims are recorded under both `GUR-074` and `GUR-075`, and 5 absent claims with cross-ID support are recorded under both `GUR-075` and `GUR-076`.

| Target | Rows | Meaning |
|---|---:|---|
| `GUR-073` | 49 | One row per same-ID collision |
| `GUR-074` | 15 | One row per no-row claim |
| `GUR-075` | 20 | One row per absent ID |
| `GUR-076` | 13 | One row per cross-ID relationship |
| `GUR-083` | 1 | One out-of-scope schema row |
| **Total** | **98** | |

### 6.2 Status distribution

| Mapping status | Rows | Unique claims / relationships |
|---|---:|---|
| `SEMANTIC_MAPPING_CONFIRMED` | 3 | 3 claims |
| `PARTIALLY_MAPPED` | 13 | 9 unique claims: the 7 historical partial claims plus `CLM-0004` and `CLM-0014`, each of which also has a confirmed relationship |
| `AMBIGUOUS` | 2 | 1 unique claim-target relationship; 1 claim |
| `ID_COLLISION_UNRESOLVED` | 49 | 49 claims |
| `NO_SUPPORTED_MAPPING` | 30 | 15 unique claims, each recorded under both `GUR-074` and `GUR-075` |
| `OUT_OF_SCOPE` | 1 | 1 schema finding, not a Phase 2 claim |
| `EXACT_MAPPING` | 0 | — |
| `SOURCE_NOT_LOCATED` | 0 | — |

**Planning-projection reconciliation:** an earlier plan projected 14 `PARTIALLY_MAPPED` and 1 `AMBIGUOUS` row, with 14 `PARTIALLY_EQUIVALENT`, 3 `EQUIVALENT` and 1 `AMBIGUOUS` relation. The evidence-based ledger does not adopt those figures: `CLM-0046` is semantically `EQUIVALENT` to its same-ID row (the evidence is partial, so the status remains `PARTIALLY_MAPPED`), and `CLM-0067` is `AMBIGUOUS` under both GUR-075 and GUR-076. The resulting counts are 13/2 and 12/4/2. This is a deliberate evidence-level correction, not a count drift.

### 6.3 Semantic relationship distribution

| Relation | Rows |
|---|---:|
| `NOT_EQUIVALENT` | 49 |
| `DEFINITION_UNAVAILABLE` | 31 |
| `PARTIALLY_EQUIVALENT` | 12 |
| `EQUIVALENT` | 4 |
| `AMBIGUOUS` | 2 |

The four `EQUIVALENT` rows are the three confirmed mappings plus `CLM-0046`→`CLM-0046`; the latter is semantically `EQUIVALENT` to its same-ID row but only `PARTIALLY_MAPPED` because E010 does not prove the script intrinsic bridge.

### 6.4 Confirmed mappings

| Mapping | Phase 2 claim | Phase 3 row | Evidence | Why confirmed |
|---|---|---|---|---|
| `WS01-M-085` | `CLM-0004` PRI removal through RemovePRI before super.Destroyed | `CLM-0050` PRI destroyed before super.Destroyed | `P3-WP02-E039` | Same call chain and ordering; E039 lines 16–18 directly confirm the RemovePRI call before `super.Destroyed`. |
| `WS01-M-087` | `CLM-0014` PRI.Destroyed calls GRI.RemovePRI(self) before super.Destroyed | `CLM-0050` PRI destroyed before super.Destroyed | `P3-WP02-E039` | Same proposition; direct source read of `PlayerReplicationInfo/Destroyed.uc` lines 14–18. |
| `WS01-M-090` | `CLM-0054` Pawn.Destroyed calls Controller.PawnDied(self) | `CLM-0049` Pawn.Destroyed calls Controller.PawnDied | `P3-WP02-E028` | Same proposition; direct source read of `Pawn/Destroyed.uc` line 22. |

No confirmed mapping resolves a mechanism. Each confirms a call/order relationship at static trace level only.

### 6.5 Partial and ambiguous relationships

- `CLM-0004`/`CLM-0014`→`CLM-0052`: E040 confirms the linear-search/RemovePRI body, but not the before-super ordering on its own.
- `CLM-0046`→`CLM-0046`: semantically equivalent claim text, but E010 proves a native `ULevel::SpawnActor` call from the constructor, not the script intrinsic bridge.
- `CLM-0056`/`CLM-0057`/`CLM-0058`→`CLM-0002`: E002 directly confirms the `ACTION_SaveGame` slot routing (slot 0→`TryAutoSave`, slot 1→`TryQuickSave`, other→`TryCheckpointSave`), but the register row text concerns serialization to slots 20/21/22 and contains the unreadable token `投资项目`. These are evidence-level partial mappings, not claim-text equivalence.
- `CLM-0064`/`CLM-0065`→`CLM-0051`: E024 proves `AActor::Destroy` does not dispatch the script `Destroyed` event; the full dispatch timing/boundary remains unresolved.
- `CLM-0066`→`CLM-0008`: E008 proves the console save request reaches `UGameEngine::SaveGame`; it does not prove serialization, format or the row's restoration claim.
- `CLM-0067`→`CLM-0008`: ambiguous. E008 is only a request-to-SaveGame edge and does not address save-file format or deserialization/restoration.

---

## 7. Collision analysis

### 7.1 Counts and text evidence

- 49 same-ID pairs are collisions: the Phase 2 claim and the same-ID Phase 3 row have different claim meaning.
- Claim-text Jaccard similarity: maximum **0.1000**, median **0.0000**. Text similarity is diagnostic only and was not used as proof.
- 0 of the 49 collision pairs share an exact source artifact with their same-ID register evidence, and 0 share an evidence ID.
- All 49 are recorded as `NOT_EQUIVALENT` and `ID_COLLISION_UNRESOLVED`.

Examples:

| ID | Phase 2 claim | Same-ID Phase 3 row | Relation |
|---|---|---|---|
| `CLM-0002` | Pawn.Controller is set to the possessing controller. | SaveGame serializes `投资项目` to LevelInfo+0x3d4 slots 20/21/22. | `NOT_EQUIVALENT` |
| `CLM-0050` | Day increment is script-invoked by the next-day action. | PRI destroyed before super.Destroyed. | `NOT_EQUIVALENT` |
| `CLM-0052` | ProcessServerTravel sets Level.NextURL and resets NextSwitchCountdown. | GRI.RemovePRI linear search mechanism. | `NOT_EQUIVALENT` |

### 7.2 Cross-ID target complication

Five register rows are used as cross-ID targets by other Phase 2 claims:

- `CLM-0002` ← `CLM-0056`, `CLM-0057`, `CLM-0058`
- `CLM-0049` ← `CLM-0054`
- `CLM-0050` ← `CLM-0004`, `CLM-0014`
- `CLM-0051` ← `CLM-0064`, `CLM-0065`
- `CLM-0052` ← `CLM-0004`, `CLM-0014`

All five target rows are themselves in the 49-collision set. A cross-ID semantic relationship therefore does not repair the target row's own ID collision. This is why the ledger records both the cross-ID mapping and the unresolved same-ID collision. No ID was renumbered or merged.

### 7.3 Register text anomaly

`CLM-0002` contains the token `投资项目` ("investment projects") in an English claim text. The token is present in the source CSV and is not a parsing artifact. It makes the row's claim text partially unreadable and reinforces the `PARTIALLY_EQUIVALENT`/evidence-only treatment of the `CLM-0056`/`CLM-0057`/`CLM-0058` relationships. It is recorded as a limitation; the source CSV was not edited.

---

## 8. Exclusions and rejected candidates

`05_MAPPING_EXCLUSIONS_AND_LIMITATIONS.csv` contains **66 rejected candidate relationships**:

- **49 same-ID rows** rejected because the same-ID register claim is a different proposition with a different locator/evidence chain.
- **17 cross-ID alternatives** rejected after examination: all 15 no-row claims plus 2 collision alternatives (`CLM-0053`, `CLM-0055`).

The cross-ID alternatives cover domain clusters (save/restoration, actor lifecycle, day transition, pickup/travel) and the strongest package/class/function overlaps. None met the evidence test. The 15 no-row claims had **0 exact source-artifact matches** against all 55 register rows.

### 8.1 Limitations of the exclusion process

- The candidate screen was targeted, not an exhaustive semantic comparison of all 4,125 Phase 2×Phase 3 pairs. The exact-artifact screen was exhaustive over the 75 claims and 55 rows; the broader semantic screen was bounded by the errata candidates, no-row claims and domain clusters.
- Jaccard similarity was used only to prioritize candidates and to characterize collisions. It is not proof of equivalence or non-equivalence.
- Three Phase 2 claims lack a source locator in the errata (`CLM-0064`, `CLM-0065`, `CLM-0068`); their mapping judgments rely on claim text and Phase 3 evidence, not a recovered Phase 2 locator.
- The 55-row register has 3 malformed rows (`CLM-0049`, `CLM-0051`, `CLM-0052`) and the `CLM-0002` text anomaly. Core fields are readable; trailing notes are not fully reliable.
- No runtime, `.usa`, fresh UELib extraction or out-of-scope CFG work was used, so runtime behavior and full native control flow remain outside this analysis.

---

## 9. Independent validation

### 9.1 Evidence reproduced from source

Seven evidence IDs back the 13 cross-ID relationships. All seven were read from existing static artifacts; no fresh extraction was performed.

| Evidence | Artifact and locator | Independent observation |
|---|---|---|
| `P3-WP01-E002` | `decompiled_functions/postal2__GameTypes__d1df12206436/ACTION_SaveGame/InitActionFor.uc :: 15-28` | Slot 0 calls `TryAutoSave`; slot 1 calls `TryQuickSave`; other slots call `TryCheckpointSave`. |
| `P3-WP01-E008` | `game/POSTAL 2/System/postal2-bin :: 0x81d5b40/0x81d5b55` | Loads `[vtable+0xe0]` and calls it; `.rodata` at `0x847cd88` contains `0x081d6420` (`UGameEngine::SaveGame`). |
| `P3-WP02-E010` | `game/POSTAL 2/System/postal2-bin :: 0x81f881f` | Call to `0x81f20a0` lies inside `ULevel::ULevel` at `0x81f85e0`; it is a native constructor call, not the script intrinsic bridge. |
| `P3-WP02-E024` | `game/POSTAL 2/System/postal2-bin :: 0x818c2b0-0x818c420` | `AActor::Destroy` calls `FArray::Remove`, `KTermActorKarma` and `UObject::Destroy`; no `ProcessEvent`/`FindFunctionChecked` call in the body. |
| `P3-WP02-E028` | `decompiled_functions/postal2__Engine__892b95e71d76/Pawn/Destroyed.uc :: 14-52` | Line 22 calls `Controller.PawnDied(self)`; lines 25–27 return for the non-authority branch; line 52 calls `super.Destroyed()`. |
| `P3-WP02-E039` | `decompiled_functions/postal2__Engine__892b95e71d76/PlayerReplicationInfo/Destroyed.uc :: 14-18` | Line 16 calls `GRI.RemovePRI(self)`; line 18 calls `super(Actor).Destroyed()`. |
| `P3-WP02-E040` | `decompiled_functions/postal2__Engine__892b95e71d76/GameReplicationInfo/RemovePRI.uc :: 13-37` | Linear search; not-found log; `PRIArray.Remove(i,1)`. |

### 9.2 Validation counts

`06_MAPPING_VALIDATION.csv` contains 22 validation rows: 13 mapping-level and 9 aggregate/integrity.

- 10 `PASS`, 12 `PARTIAL`, 0 `FAIL`, 0 `NOT_VERIFIABLE`.
- The 3 confirmed mappings are `REPRODUCED`.
- The 10 partial/ambiguous relationships are `PARTIALLY_REPRODUCED`.
- 49 collisions, 15 no-row, 20 absent, 55 register rows, 75 Phase 2 claims and 0 exact text matches were reproduced.
- 28 malformed rows across 5 verification-register CSVs were reproduced.
- 4/4 protected baselines match.
- Sealed manifests: closure 6/6, conformance 6/6, readiness 11/11, PCE-01 triage 7/7.

### 9.3 Validation conclusion

The three confirmed mappings and all 10 partial/ambiguous relationships are independently grounded in the cited static artifacts. The three historical `MAPPED` downgrades are not validation failures of the source evidence; they are claim-level conclusions that the register row text is not semantically equivalent even where the cited evidence supports the Phase 2 claim. No equivalence was fabricated from IDs, names or text similarity.

---

## 10. G09 impact

G09 — **Cross-phase traceability: no fabricated equivalence** — remains **`PARTIAL`**. The Phase 3 closure record's condition C05 remains unchanged, and the normalized gate summary remains 9 `PASS`, 1 `PARTIAL` (G09), 0 `FAIL`, 0 `NOT_VERIFIABLE`.

The historical G09 counts remain visible and unchanged:

- 75 Phase 2 claims.
- 55 register rows.
- 6 historical `MAPPED`.
- 5 historical `PARTIALLY_MAPPED`.
- 49 ID collisions.
- 15 no-row claims.
- 20 absent IDs.
- 0 exact text matches.

PCE-WS-01 adds a derivative refinement, not a gate change:

- Claim-level: 3 confirmed, 7 partial, 1 ambiguous, 49 collision, 15 no-supported.
- Relationship-level: 13 cross-ID relationships (3 confirmed, 9 partial-status, 1 ambiguous) plus 49 same-ID collision rows.
- The 49 collisions and 15 no-supported claims remain the reason G09 cannot move to `PASS`.

**G09 impact:** traceability is improved for the 11 historical candidates, but G09 remains `PARTIAL`; no closure eligibility is created and no mechanism is resolved.

---

## 11. 89-entry register impact

The authoritative register remains **89 entries**. No row was added, deleted, relabelled or status-changed. The five target rows remain byte-identical to the source.

| Target | Original status | Current status after analysis | Proposed derivative disposition |
|---|---|---|---|
| `GUR-073` | `UNMAPPED_ID_COLLISION` | `UNMAPPED_ID_COLLISION` | Retain open; adopt collision ledger; do not renumber. |
| `GUR-074` | `UNMAPPED_NO_REGISTER_ROW` | `UNMAPPED_NO_REGISTER_ROW` | Retain open; register expansion only under separate authorization. |
| `GUR-075` | `ABSENT` | `ABSENT` | Retain open; 20-row expansion/annotation only under separate authorization. |
| `GUR-076` | `PARTIAL` | `PARTIAL` | Retain open; adopt 13-row mapping ledger; keep partial/ambiguous flags. |
| `GUR-083` | `NONCONFORMANT_SCHEMA` | `NONCONFORMANT_SCHEMA` | Retain open; schema errata only under separate authorization. |

**Register impact:** 0 status changes, 0 new rows, 0 edits. The 89-entry register and all Phase 3 closure statuses are unchanged.

---

## 12. Unresolved questions and residual risk

1. **49 collisions:** can any same-ID collision be resolved by an authorized re-identification or renumbering? PCE-WS-01 records the collision but does not repair the IDs.
2. **15 no-row claims:** should new register rows be created, or should the claims remain explicitly unmapped? Either path needs separate authorization.
3. **20 absent IDs:** should the register be expanded to 75 rows, or should the 20 IDs receive derivative annotations? No rows were created.
4. **Partial mappings:** 7 claims remain partial (3 in the register, 4 absent). What additional static evidence would upgrade them without runtime, `.usa`, fresh UELib extraction or out-of-scope CFG work?
5. **Ambiguous mapping:** `CLM-0067` remains ambiguous because E008 does not address save-file format or deserialization. Is there an existing authorized artifact that does?
6. **Missing Phase 2 locators:** `CLM-0064`, `CLM-0065` and `CLM-0068` have no source path in the errata locator field. Can the original locators be recovered from existing records?
7. **Schema defects:** 28 malformed rows across 5 CSVs, including 3 rows used by the mapping. What derivative schema repair is required, and under what authorization?
8. **Register text anomaly:** `CLM-0002` contains the unreadable token `投资项目`. Is this a local corruption, an encoding artifact or a translation remnant?
9. **Mechanism:** no mapping in this workstream resolves a technical mechanism. The confirmed mappings are call/order trace relationships only.
10. **Closure:** no result in this workstream makes any GUR row, WP or gate closure-eligible. G09 remains `PARTIAL`; Phase 3 remains administratively closed with unresolved evidence.

---

## 13. Next actions and authorization boundary

### 13.1 Available now (derivative only)

- Retain `01`–`07` and this report as the PCE-WS-01 derivative record.
- Use the 13-row cross-ID ledger as the semantic baseline for downstream workstreams, with the partial/ambiguous labels intact.
- Use the collision ledger and exclusion ledger to prevent ID-only or name-only re-mapping.
- Keep the 89-entry register, all Phase 2/Phase 3 records, the closure record and all manifests unchanged.

### 13.2 Requires separate authorization

- Editing or annotating the five target GUR rows.
- Expanding the 55-row register to 75 rows or creating new claim rows.
- Renumbering, merging or relabelling any claim ID.
- Repairing the 5 verification-register CSVs or issuing a schema errata.
- Recovering the three missing Phase 2 locators from new sources.
- Runtime observation, `.usa` access, fresh UELib extraction or out-of-scope CFG reconstruction.
- Reopening Phase 3, creating WP05/Phase 3.3, or changing any closure status.

### 13.3 Handoffs

- **PCE-WS-02:** helper/predicate ambiguity underlying the F2 items.
- **PCE-WS-03:** SaveGame serialization and the `CLM-0002`/`CLM-0056`/`CLM-0057`/`CLM-0058` evidence boundary.
- **PCE-WS-04:** actor lifecycle, PRI/GRI destruction and the `CLM-0046`/`CLM-0051`/`CLM-0054` relationships.
- **PCE-WS-06:** runtime, save-file and scope-limited items.
- **PCE-WS-07:** documentation/rendering items.

The handoffs are questions, not findings. No handoff authorizes a source edit or a mechanism claim.

---

## 14. Protected-artifact integrity and output validation

### 14.1 Protected baselines

| Baseline | Expected SHA-256 | Observed | Result |
|---|---|---|---|
| Database `database/postal2_reverse.sqlite3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | PASS |
| ELF `game/POSTAL 2/System/postal2-bin` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | PASS |
| Parser V2.1 `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py` | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | PASS |
| WP03 disassembly `/tmp/opencode/postal2_disasm.txt` | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` | PASS |

### 14.2 Sealed manifests

| Manifest | Entries | Verified | Result |
|---|---:|---:|---|
| `analysis/phase3/administrative_closure/MANIFEST.sha256` | 6 | 6 | PASS |
| `analysis/phase3/global_reconciliation_closure_readiness_conformance/MANIFEST.sha256` | 6 | 6 | PASS |
| `analysis/phase3/global_reconciliation_closure_readiness/MANIFEST.sha256` | 11 | 11 | PASS |
| `analysis/post_closure/unresolved_evidence_triage/MANIFEST.sha256` | 7 | 7 | PASS |

### 14.3 Output validation

- 9 files in the PCE-WS-01 output root: 7 CSVs, 1 report, 1 manifest.
- `MANIFEST.sha256` covers the first eight files and excludes itself; 8/8 entries verified.
- All CSV files are UTF-8 with LF line endings, exact headers, consistent row widths and unique IDs.
- `03` covers all 75 Phase 2 claims and all five target GURs; `04` covers 49 collisions and 20 absent IDs; `05` covers 66 rejected candidates; `06` covers 13 mapping relationships and 9 aggregate checks.
- No `.usa` file was read or modified. No game or runtime test was run. No fresh UELib extraction or out-of-scope CFG reconstruction was performed. No protected source was edited.

---

## Final outcome

**`REMAP_COMPLETE_WITH_UNRESOLVED_RELATIONSHIPS`**

PCE-WS-01 completed the evidence-based remapping of `GUR-073`, `GUR-074`, `GUR-075`, `GUR-076` and `GUR-083` without reopening Phase 3 or modifying any protected source. All 75 Phase 2 claims are accounted for: 49 remain in unresolved ID collisions, 15 have no supported register mapping, 3 have confirmed semantic mappings, 7 have partial mappings, and 1 remains ambiguous. The 6 historical `MAPPED` dispositions are 3 confirmed and 3 downgraded to evidence-level partial; the 5 historical `PARTIALLY_MAPPED` dispositions are 4 retained and 1 downgraded to ambiguous. The 89-entry register is unchanged, G09 remains `PARTIAL`, all Phase 3 statuses and the administrative closure remain unchanged, and no technical mechanism is claimed resolved. The remaining work requires separate authorization for record edits, register expansion, schema repair, missing-locator recovery, runtime/save access or extraction.

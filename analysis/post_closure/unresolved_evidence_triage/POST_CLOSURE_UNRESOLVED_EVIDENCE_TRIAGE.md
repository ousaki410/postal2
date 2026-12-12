# PCE-01 Post-Closure Unresolved Evidence Triage

**Document ID:** `PCE-01-TRIAGE-01`  
**Date:** 2026-12-11  
**Status:** `COMPLETE`  
**Final decision:** `READY_TO_PROPOSE_NEXT_WORKSTREAM`  
**Output root:** `analysis/post_closure/unresolved_evidence_triage/`  
**Authoritative basis:** `analysis/phase3/global_reconciliation_closure_readiness/06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` (89 entries)

---

## 1. Executive summary

PCE-01 reconciles all 89 unresolved-evidence entries retained by the Phase 3 administrative closure, assesses their dependencies and evidence feasibility, proposes bounded research workstreams, and recommends one primary next activity. The closure itself is immutable: this triage does not reopen Phase 3, does not create WP05 or Phase 3.3, does not modify any closure record or protected source, and does not claim that any mechanism is resolved.

The 89-entry accounting is reproduced exactly:

- **59 WP-level items** — WP01 12, WP02 10, WP03 24, WP04 13 — map one-to-one to the four WP unresolved registers.
- **30 global/errata-only items** — retained from cross-WP, Phase 2, Phase 3.2, RIDE23, verification-register and authorization records.
- **59 + 30 = 89**, with every original ID preserved and no item merged.

The authoritative classification totals are **F1 13 / F2 18 / F3 7 / F4 26 / F5 20 / F6 5**. These are the register's labels, not the differing labels supplied in the task table; the count match is non-substantive and is documented as a source-governance finding in §3.2.

**15 entries are runtime-required (`YES`)** and **2 are partially runtime-dependent (`PARTIAL`)**. **5 entries are authorization-limited (F6)**, which is a cross-label, not an additional class. The runtime set is not a subset of F1: `GUR-069` is F1 but runtime-`NO` (Mermaid rendering), and `GUR-071` is F4 but runtime-`YES`.

The triage produced a 106-edge dependency graph over 84 of the 89 items, an eight-category feasibility classification of all 89 items, seven research-workstream candidates plus a retained bucket, and a 27-row authorization matrix. The recommended primary workstream is **`PCE-WS-01` — Phase 2 / Phase 3 Semantic Claim Remapping**, which is static, bounded, uses existing authorized records, and addresses the cross-phase traceability defect without runtime, `.usa`, fresh UELib extraction, out-of-scope CFG work, or protected-source modification.

**No closure status changed.** WP01–WP03 remain `CLOSED_WITH_UNRESOLVED_EVIDENCE`; WP04 remains `PARTIAL`; formal research completeness remains `PARTIAL`; gate G09 remains `PARTIAL`; the register remains 89 entries.

---

## 2. Scope, authority and immutability

### 2.1 In scope

- Reconcile the 89 retained unresolved-evidence entries against their source reports, WP registers, errata and closure records.
- Build an item master, dependency graph, feasibility matrix, candidate workstreams, recommendation and authorization matrix.
- Preserve all original IDs and classifications; distinguish already-authorized static work from work requiring fresh authorization.
- Recommend a highest-value, lowest-risk next research activity.

### 2.2 Out of scope and prohibited

- Running the game or any runtime test.
- Accessing, creating or modifying `.usa` save files.
- Fresh UELib extraction or rebuilding CFGs.
- Modifying Parser V2.1, the importer, original assets, closure records, WP01–WP04 packages, Errata, Independent Acceptance records, manifests, the 89-entry register, or protected baselines.
- Creating WP05, starting Phase 3.3, reopening Phase 3, or updating any Phase 3 status.

### 2.3 Immutability statement

The Phase 3 administrative closure record (`analysis/phase3/administrative_closure/`, `P3-AC-2026-12-10`) is immutable. This triage reads it but does not alter it. The 89-entry register is the authoritative unresolved-evidence record and is preserved verbatim; PCE-01 adds derivative analysis only, under its own output root.

---

## 3. Sources and source-governance finding

### 3.1 Authoritative sources

| Source | Role |
|---|---|
| `analysis/phase3/global_reconciliation_closure_readiness/06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` | Authoritative 89-entry register |
| `analysis/phase3/workstreams/P3-WP01-player-state-persistence/07_SAVE_LOAD_UNRESOLVED_REGISTER.csv` | WP01 12-item source |
| `analysis/phase3/workstreams/P3-WP02-native-actor-lifecycle/08_P3_WP02_UNRESOLVED_REGISTER.csv` | WP02 10-item source |
| `analysis/phase3/workstreams/P3-WP03-day-level-transition-state-continuity/23_UNRESOLVED_REGISTER.csv` | WP03 24-item source |
| `analysis/phase3/workstreams/P3-WP04-native-travel-callback-map-load/18_WP04_UNRESOLVED_REGISTER.csv` | WP04 13-item source |
| `analysis/phase3/global_reconciliation_closure_readiness/03_CLAIM_TRACEABILITY_CROSSWALK.csv` | Phase 2/Phase 3 claim crosswalk (54 rows) |
| `analysis/phase3/closure_errata/04_PHASE2_CLAIM_SEMANTIC_MAPPING.csv` | Phase 2 semantic-mapping dispositions (75 rows) |
| `analysis/phase3/administrative_closure/PHASE3_ADMINISTRATIVE_CLOSURE_RECORD.md` | Immutable closure record |
| WP reports, acceptance errata, closure errata and verification-register CSVs | Item-level evidence locators |

### 3.2 Source-governance finding: task labels vs authoritative labels

The task table supplied a six-label taxonomy whose counts match the authoritative register but whose semantics do not. The register is authoritative; its labels were preserved and no item was relabelled.

| Code | Task-supplied label | Authoritative register label | Count | Finding |
|---|---|---|---|---|
| F1 | `STATIC_RESOLVABLE` | `RUNTIME_ONLY_NOT_VERIFIABLE` | 13 | Semantics are inverted: the register says runtime-only, not statically resolvable. |
| F2 | `RUNTIME_AUTHORIZATION_REQUIRED` | `DECOMPILER_HELPER_AMBIGUITY` | 18 | Register attributes the gap to decompiler helper ambiguity, not runtime authorization. |
| F3 | `SCOPE_DEFERRED` | `DATA_OR_ASSET_MISSING` | 7 | Register attributes the gap to missing data/assets, not scope deferral. |
| F4 | `SOURCE_OR_LOCATOR_GAP` | `ORDER_RELATION_UNPROVEN` | 26 | Register identifies unproven order/identity relations, not merely locator gaps. |
| F5 | `DOCUMENTATION_CONFORMANCE` | `HISTORICAL_RECORD_DISCREPANCY` | 20 | Register records historical discrepancies, not a conformance programme. |
| F6 | `NOT_ACTIONABLE` | `AUTHORIZATION_LIMIT` | 5 | Register records a specific authorization limit, not general non-actionability. |

**Disposition:** `PCE01-FND-01` — preserve the authoritative labels in all deliverables, do not force the task taxonomy onto the register, and treat the count match as non-substantive. Any future workstream must use the register's labels and codes.

---

## 4. Work Item A — 89-item reconciliation

### 4.1 Reproduced accounting

| Population | Count | Composition |
|---|---:|---|
| WP-level items | 59 | WP01 12; WP02 10; WP03 24; WP04 13 |
| Global/errata-only items | 30 | See §4.2 |
| **Total** | **89** | 59 + 30 |

### 4.2 Global/errata-only composition (30)

| Source scope | Count | Global IDs |
|---|---:|---|
| WP01 (global-only) | 3 | GUR-013, GUR-014, GUR-015 |
| WP02 (global-only) | 3 | GUR-026, GUR-027, GUR-028 |
| WP03 (global-only) | 2 | GUR-053, GUR-054 |
| WP04 (global-only) | 4 | GUR-069, GUR-070, GUR-071, GUR-088 |
| WP03/WP04 | 1 | GUR-055 |
| ALL | 6 | GUR-079, GUR-084, GUR-085, GUR-086, GUR-087, GUR-089 |
| PHASE2 | 4 | GUR-073, GUR-074, GUR-075, GUR-076 |
| PHASE3.2 | 2 | GUR-081, GUR-082 |
| RIDE23 | 1 | GUR-072 |
| PHASE2/INTEGRATION-C | 1 | GUR-077 |
| PHASE3 | 1 | GUR-078 |
| WP01/CLOSURE | 1 | GUR-080 |
| VERIFICATION REGISTER | 1 | GUR-083 |
| **Total** | **30** | |

### 4.3 Classification totals (authoritative labels)

| Code | Label | Count | Global IDs (abbreviated) |
|---|---|---:|---|
| F1 | `RUNTIME_ONLY_NOT_VERIFIABLE` | 13 | GUR-004, 012, 013, 031, 032, 048, 049, 058, 059, 060, 069, 079, 085 |
| F2 | `DECOMPILER_HELPER_AMBIGUITY` | 18 | GUR-001, 006, 009, 010, 019, 022, 025, 029, 030, 036, 037, 051, 056, 057, 061, 062, 066, 086 |
| F3 | `DATA_OR_ASSET_MISSING` | 7 | GUR-005, 007, 016, 021, 035, 038, 039 |
| F4 | `ORDER_RELATION_UNPROVEN` | 26 | GUR-003, 008, 011, 017, 018, 020, 023, 024, 026, 027, 033, 034, 040, 041, 042, 043, 044, 045, 046, 052, 063, 065, 067, 068, 071, 087 |
| F5 | `HISTORICAL_RECORD_DISCREPANCY` | 20 | GUR-014, 015, 028, 053, 054, 055, 064, 070, 072, 073, 074, 075, 076, 077, 080, 081, 082, 083, 088, 089 |
| F6 | `AUTHORIZATION_LIMIT` | 5 | GUR-002, 047, 050, 078, 084 |
| **Total** | | **89** | |

### 4.4 Runtime-required cross-label (15 + 2 partial)

**Runtime `YES` (15):** `GUR-002`, `GUR-004`, `GUR-012`, `GUR-013`, `GUR-031`, `GUR-032`, `GUR-048`, `GUR-049`, `GUR-058`, `GUR-059`, `GUR-060`, `GUR-071`, `GUR-079`, `GUR-084`, `GUR-085`.

Composition: 12 F1 + 2 F6 (`GUR-002`, `GUR-084`) + 1 F4 (`GUR-071`) = 15.

**Runtime `PARTIAL` (2):** `GUR-027`, `GUR-043`.

**Runtime `NO` (72).**

Cross-label notes:

- `GUR-069` is F1 but runtime-`NO`: it is an environment/rendering gap, not a runtime test. The 15 runtime entries are therefore **not** a subset of F1.
- `GUR-071` is F4 but runtime-`YES`: the Browse per-session LoadMap branch selection cannot be settled statically.
- `GUR-047` and `GUR-050` are F6 authorization-limited by handoff, but runtime-`NO`; they are static serializer/autosave handoffs.
- `GUR-078` is F6 by scope, not runtime or save access.

### 4.5 Authorization-limited cross-label (5)

`GUR-002`, `GUR-047`, `GUR-050`, `GUR-078`, `GUR-084`.

This is **one F6 class of five entries**, not an additional class. Their authorization domains differ:

- `.usa` save access: `GUR-002`, `GUR-084` (both runtime-`YES`).
- WP01 serializer/autosave handoff: `GUR-047`, `GUR-050` (runtime-`NO`).
- Phase 3.3/WP05 scope: `GUR-078` (runtime-`NO`).

### 4.6 Original-ID retention

All 89 original IDs are retained verbatim in `01_UNRESOLVED_ITEM_MASTER.csv` and `03_EVIDENCE_FEASIBILITY_MATRIX.csv`.

- WP01: 12/12 original `UR-*` IDs mapped one-to-one.
- WP02: 10/10 original `UR-*` IDs mapped one-to-one.
- WP03: 24/24 original `UR-*` IDs mapped one-to-one.
- WP04: 13/13 original `UR-WP04-*` IDs mapped one-to-one.
- Global/errata-only: 30/30 original labels retained, including aggregate labels such as `PRI/GRI lifecycle`, `NL2 aggregate`, `D06; TB-09`, `CLM-0047; CLM-0048; CLM-0058..CLM-0075`, `.usa`, and `__NFUN_* family`.

No item was split, merged or renumbered. Where two register rows describe the same proposition (for example `GUR-042`/`GUR-063`, `GUR-003`/`GUR-046`/`GUR-067`, and `GUR-073`/`GUR-076`), the relationship is recorded as an edge; the rows remain separate.

---

## 5. Work Item B — Dependency graph

### 5.1 Graph summary

| Metric | Value |
|---|---:|
| Edges | 106 |
| Nodes with at least one edge | 84 |
| Isolated items (no evidence-backed edge) | 5 |
| Clusters | 8 (B1–B6 required; B7–B8 supplementary) |

**Isolated items:** `GUR-012`, `GUR-048`, `GUR-049`, `GUR-051`, `GUR-060`. They were left unconnected rather than forced into a name-similarity edge.

### 5.2 Relationship types

Only the four permitted types are used:

| Type | Count | Meaning |
|---|---:|---|
| `CONFIRMED_DEPENDENCY` | 15 | The register or a primary locator explicitly links the two items, or they are the same proposition at different scope. |
| `PARTIAL_DEPENDENCY` | 74 | The items share a mechanism or one informs the other, but neither proves the other. |
| `SHARED_CONCEPT` | 14 | Same theme, no proven dependency. |
| `UNVERIFIED_RELATIONSHIP` | 3 | Plausible thematic link, but the register does not evidence a dependency; retained as unverified. |

No edge was created from a name match alone. The three `UNVERIFIED_RELATIONSHIP` edges are `GUR-022`↔`GUR-086`, `GUR-011`↔`GUR-030`, and `GUR-030`↔`GUR-059`.

### 5.3 Clusters

| Cluster | Edges | Scope |
|---|---:|---|
| B1 `B1_NATIVE_HELPER` | 10 | Helper-token identity, predicates and adjacent decompiler reconstruction |
| B2 `B2_PLAYER_SAVEGAME` | 14 | Player state, SaveGame serialization and object identity |
| B3 `B3_DAY_TRAVEL` | 26 | Day commit, travel dispatch, map load and state continuity |
| B4 `B4_ACTOR_LIFECYCLE` | 11 | Destruction dispatch, actor lifecycle and PRI/GRI completion |
| B5 `B5_DATA_PERSISTENCE` | 7 | Data coverage, persistence records and identity themes |
| B6 `B6_CROSS_PHASE` | 8 | Phase 2/Phase 3 claim traceability |
| B7 `B7_HISTORICAL` (supplementary) | 18 | Historical totals, errata, retained FAIL records |
| B8 `B8_AUTHORIZATION_AGGREGATE` (supplementary) | 12 | Runtime/save/scope aggregates and authorization boundaries |

B7 and B8 were added because those edges could not be placed in B1–B6 without distorting the mechanism clusters. They are supplementary, not substitutes for the six required clusters.

### 5.4 Highest-degree nodes

`GUR-089` (9 edges, historical FAIL ledger), `GUR-044` (7), and `GUR-001`, `GUR-004`, `GUR-085`, `GUR-086`, `GUR-083`, `GUR-076` (5 each). These are cross-cutting records or aggregates; high degree does not mean the item is resolved or that a mechanism is proven.

---

## 6. Work Item C — Evidence feasibility matrix

`03_EVIDENCE_FEASIBILITY_MATRIX.csv` classifies all 89 items into exactly one of eight next-step categories.

### 6.1 Eight categories

| Category | Count | Definition | Authorization posture |
|---|---:|---|---|
| `C1_STATIC_EXISTING_EVIDENCE` | 8 | Re-analysis of static artifacts already produced and authorized for reading; no new extraction. | `ALREADY_AUTHORIZED` |
| `C2_NEW_STATIC_ANALYSIS` | 44 | New static analysis/extraction (decompiler, native, serializer, data) under a separate static workstream. | `FRESH_AUTHORIZATION_REQUIRED` |
| `C3_DOCUMENTATION_RECONCILIATION` | 7 | Records/errata reconciliation; analysis is static, but editing protected records needs separate authorization. | `FRESH_AUTHORIZATION_REQUIRED` |
| `C4_RUNTIME_OBSERVATION` | 12 | Authorized runtime observation/test. | `FRESH_AUTHORIZATION_REQUIRED` |
| `C5_SAVE_FILE_ACCESS` | 3 | Authorized `.usa` inspection or creation. | `FRESH_AUTHORIZATION_REQUIRED` |
| `C6_SCOPE_AUTHORIZATION` | 1 | Phase 3.3/WP05 or other out-of-scope authorization. | `FRESH_AUTHORIZATION_REQUIRED` |
| `C7_EXTERNAL_ENVIRONMENT` | 1 | Approved external renderer/tool. | `FRESH_AUTHORIZATION_REQUIRED` |
| `C8_RETAINED_NO_ACTION` | 13 | Corrected/superseded/withdrawn/retained by design; no research action. | `NO_ACTION_REQUIRED` |
| **Total** | **89** | | |

Authorization split: **8 already authorized**, **68 fresh authorization required**, **13 no action required**.

### 6.2 Classification × next-step category

| Code | C1 | C2 | C3 | C4 | C5 | C6 | C7 | C8 | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| F1 | 0 | 0 | 0 | 11 | 1 | 0 | 1 | 0 | 13 |
| F2 | 2 | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 18 |
| F3 | 0 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 7 |
| F4 | 6 | 19 | 0 | 1 | 0 | 0 | 0 | 0 | 26 |
| F5 | 0 | 0 | 7 | 0 | 0 | 0 | 0 | 13 | 20 |
| F6 | 0 | 2 | 0 | 0 | 2 | 1 | 0 | 0 | 5 |
| **Total** | **8** | **44** | **7** | **12** | **3** | **1** | **1** | **13** | **89** |

### 6.3 Key feasibility findings

- **44 items** require new static analysis. This is the largest category and the main reason a static workstream is more realistic than a runtime campaign under the current authorization.
- **12 items** are runtime-only and **3** are save-file-only; together with the 1 scope item, **16 items** form the runtime/save/scope campaign that cannot be addressed without fresh authorization. **1 further item** requires an external renderer.
- **8 items** are already resolvable from existing static evidence; they are the lowest-cost targets for a first pass.
- **13 items** are retained no-action records; they must remain visible and must not be reopened.
- **7 items** are documentation reconciliation; they include the recommended PCE-WS-01 core.
- The two `PARTIAL` runtime items (`GUR-027`, `GUR-043`) are classified as `C2` because their next step is a static lifecycle/travel trace; runtime confirmation is residual. The two F6 handoff items (`GUR-047`, `GUR-050`) are also `C2` because their next step is static serializer work, not save-file access.

---

## 7. Work Item D — Research workstream candidates

`04_RESEARCH_WORKSTREAM_CANDIDATES.csv` defines seven candidates plus a retained bucket. Priorities are qualitative only; no numerical productivity prediction is made.

| Candidate | Name | Items | Qualitative value | Qualitative risk | Priority |
|---|---|---:|---|---|---|
| `PCE-WS-01` | Phase 2 / Phase 3 Semantic Claim Remapping | 5 | HIGH | LOW | `P1_RECOMMENDED` |
| `PCE-WS-02` | Native Helper Token and Decompiler Reconstruction Mapping | 11 | HIGH | MEDIUM | `P2_STRONG_ALTERNATIVE` |
| `PCE-WS-03` | Player State and SaveGame Serialization Trace | 9 | HIGH | MEDIUM | `P2_STRONG_ALTERNATIVE` |
| `PCE-WS-04` | Actor Lifecycle and PRI/GRI Completion | 10 | MEDIUM | MEDIUM | `P3_VIABLE` |
| `PCE-WS-05` | Day, Travel and World-State Static Continuity | 22 | MEDIUM | HIGH | `P4_BROAD_DEFERRED` |
| `PCE-WS-06` | Authorized Runtime, Save-File and Scope Campaign | 16 | HIGH ultimate | HIGH | `P5_BLOCKED_DEFERRED` |
| `PCE-WS-07` | Documentation Integrity and Rendering Closeout | 3 | MEDIUM | LOW | `P2_PARALLEL_QUICK_WIN` |
| `NONE_RETAINED` | Retained / no-action bucket (not a candidate) | 13 | NONE | NONE | `NO_ACTION` |
| **Total** | | **89** | | | |

The four required candidate families are present: Phase 2/Phase 3 remapping (`PCE-WS-01`), native helper mapping (`PCE-WS-02`), Player State/SaveGame (`PCE-WS-03`), and actor lifecycle/PRI-GRI (`PCE-WS-04`). The additional candidates cover day/travel continuity, the deferred runtime/save/scope campaign, and documentation/rendering closeout.

---

## 8. Work Item E — Recommendation

**Primary recommendation: `PCE-WS-01` — Phase 2 / Phase 3 Semantic Claim Remapping.**

### 8.1 Selected and excluded IDs

**Selected for resolution (5):** `GUR-073`, `GUR-074`, `GUR-075`, `GUR-076`, `GUR-083`.

**Read-only supporting evidence:** `GUR-054`, `GUR-077`, `GUR-089`.

**Excluded:** the 16 runtime/save/scope rows assigned to `PCE-WS-06`; all mechanism rows assigned to `PCE-WS-02`–`PCE-WS-05`; the 3 documentation/rendering rows assigned to `PCE-WS-07` (`GUR-064`, `GUR-069`, `GUR-072`); and the 13 retained rows (`GUR-014`, `GUR-015`, `GUR-028`, `GUR-053`, `GUR-054`, `GUR-055`, `GUR-070`, `GUR-077`, `GUR-080`, `GUR-081`, `GUR-082`, `GUR-088`, `GUR-089`).

### 8.2 Research questions

1. How many distinct Phase 2 claims exist under the 75-row matrix, and how many have a Phase 3 register row?
2. Which of the 55 register rows are same-ID different-claim collisions (49)?
3. Which 15 Phase 2 claims have no register row, and can any be mapped without changing IDs?
4. Which 20 Phase 2 IDs are absent, and what is each disposition?
5. What is the exact text-match count (currently zero), and what evidence-based normalization produces partial matches?
6. Which verification-register CSVs have schema defects, and what derivative repair is needed?
7. Can the 6 `MAPPED` and 5 `PARTIALLY_MAPPED` dispositions be confirmed?

### 8.3 Planned deliverables

`01_PHASE2_CLAIM_INVENTORY.csv`, `02_SEMANTIC_MATCH_LEDGER.csv`, `03_ID_COLLISION_LEDGER.csv`, `04_ABSENT_ROW_LEDGER.csv`, `05_SCHEMA_DEFECT_LEDGER.csv`, `06_COUNT_RECONCILIATION.csv`, `PCE_WS01_REPORT.md`, `MANIFEST.sha256`.

### 8.4 Validation, authorization and stop conditions

- **Validation:** exact reconciliation of 75/55/20/49/15/6/5; original-ID preservation; no name-only mapping; dual-entry reconciliation; schema checks; before/after SHA-256 of protected sources.
- **Authorization:** a new static/documentation charter limited to read-only analysis of existing records and new derivative artifacts. No runtime, `.usa`, fresh UELib extraction, out-of-scope CFG, or protected-source modification. No Phase 3 status update.
- **Stop conditions:** record `AMBIGUOUS`/`UNMAPPED` rather than infer; stop if a protected record would need editing; stop if counts do not reconcile; hand off runtime/save/extraction questions; do not change any closure status.

### 8.5 Expected effect on the 89-entry register

Up to 5 rows (`GUR-073`–`GUR-076`, `GUR-083`) can receive a documented disposition or a narrower residual question. The register remains 89 entries and is not edited. No mechanism claim is upgraded. WP01–WP03 remain `CLOSED_WITH_UNRESOLVED_EVIDENCE`; WP04 remains `PARTIAL`; formal research completeness remains `PARTIAL`; G09 remains `PARTIAL`.

The full recommendation, including the alternative comparison, is in `05_NEXT_WORKSTREAM_RECOMMENDATION.md`.

---

## 9. Work Item F — Authorization posture

`06_RESEARCH_AUTHORIZATION_MATRIX.csv` contains 27 rows covering the current PCE-01 authorizations, the proposed PCE-WS-01 charter, each other candidate, and the retained bucket. It explicitly records the following prohibitions:

| Prohibition | Status | Consequence |
|---|---|---|
| Unauthorized runtime execution | `PROHIBITED` | Runtime rows remain `NOT_VERIFIABLE`; only `PCE-WS-06` could request authorization. |
| `.usa` access, creation or modification | `PROHIBITED` | `GUR-002`, `GUR-013`, `GUR-084` remain blocked. |
| Fresh UELib extraction | `PROHIBITED` | Helper/native questions must wait for a separately authorized static workstream. |
| Out-of-scope CFG rebuild | `PROHIBITED` | No broad native reconstruction in PCE-01. |
| Protected-source modification | `PROHIBITED` | Closure records, WP01–WP04, Errata, Independent Acceptance, manifests, register and baselines remain byte-identical. |
| Phase 3 status update / reopening / WP05 / Phase 3.3 | `PROHIBITED` | Closure statuses and effective record state remain unchanged. |

The matrix also distinguishes `AUTHORIZED_UNDER_PCE01` (read, write deliverables, hash), `AUTHORIZED_UNDER_PROPOSED_WS01` (new static/documentation charter), `REQUIRES_FRESH_AUTHORIZATION` (the other candidates), and `NO_ACTION_REQUIRED` (retained rows).

---

## 10. Verification

### 10.1 Deliverables and manifest

The output root contains **8 files**: the 7 substantive deliverables plus `MANIFEST.sha256`. The manifest covers the first 7 and excludes itself.

| File | Role |
|---|---|
| `POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md` | This report |
| `01_UNRESOLVED_ITEM_MASTER.csv` | 89-row item master, 19 columns |
| `02_UNRESOLVED_DEPENDENCY_GRAPH.csv` | 106 edges, 7 columns |
| `03_EVIDENCE_FEASIBILITY_MATRIX.csv` | 89 rows, 18 columns |
| `04_RESEARCH_WORKSTREAM_CANDIDATES.csv` | 8 rows (7 candidates + retained bucket), 18 columns |
| `05_NEXT_WORKSTREAM_RECOMMENDATION.md` | Primary recommendation |
| `06_RESEARCH_AUTHORIZATION_MATRIX.csv` | 27 rows, 11 columns |
| `MANIFEST.sha256` | Hashes of the first 7 files |

### 10.2 Accounting and integrity checks

- **File count:** 8; manifest coverage 7/7.
- **Unique IDs:** 89 unique global IDs in `01` and `03`; 106 unique edge IDs in `02`; no duplicate rows.
- **89-entry accounting:** 59 WP + 30 global = 89; F1 13 / F2 18 / F3 7 / F4 26 / F5 20 / F6 5.
- **Original-ID retention:** 12/12 WP01, 10/10 WP02, 24/24 WP03, 13/13 WP04, 30/30 global-only; 0 splits and 0 merges.
- **Runtime cross-label:** 15 `YES` (12 F1 + 2 F6 + 1 F4), 2 `PARTIAL`, 72 `NO`; `GUR-069` F1/`NO` and `GUR-071` F4/`YES` recorded.
- **Authorization cross-label:** 5 F6 entries recorded without adding a class.
- **No unauthorized operations:** no game run, no `.usa` access, no fresh UELib extraction, no CFG rebuild, no Parser V2.1/importer edit, no original-asset edit, no Phase 3 status update.
- **Protected baselines:** 4/4 SHA-256 matches at triage time.
  - Database: `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`
  - ELF: `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`
  - Parser V2.1: `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`
  - WP03 disassembly: `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151`
- **Sealed packages:** closure manifest 6/6, conformance manifest 6/6, original Global Reconciliation manifest 11/11 — all verified.
- **CSV hygiene:** exact headers, LF line endings, UTF-8, no embedded row breaks.

### 10.3 Verification command record

The manifest is verified with `sha256sum -c MANIFEST.sha256` from the output root. The three sealed manifests are verified the same way from their own directories. The four protected baselines are hashed directly. All checks passed at triage time.

---

## 11. Limitations and residual evidence

1. **Runtime evidence is absent by design.** The 15 `YES` and 2 `PARTIAL` runtime items cannot be resolved in PCE-01. No runtime claim is made.
2. **Save-file evidence is absent by design.** `GUR-002`, `GUR-013` and `GUR-084` remain blocked; no save behavior is claimed.
3. **New static extraction is not authorized in PCE-01.** The 44 `C2` items require a future static workstream; helper-token mapping may remain partially irreducible.
4. **Documentation reconciliation is not execution.** `PCE-WS-01` can produce derivative mapping artifacts, but it cannot edit the protected Phase 2/Phase 3 registers or closure record.
5. **The dependency graph is evidence-bounded.** It contains 3 `UNVERIFIED_RELATIONSHIP` edges and 74 `PARTIAL_DEPENDENCY` edges; it does not merge items or prove a mechanism. Five items remain isolated rather than forced into a name-only edge.
6. **The task-label mismatch is a source-governance finding, not a data error.** The counts match, but the semantics differ; the register labels govern.
7. **No mechanism is resolved.** This triage is an evidence and feasibility assessment, not a new mechanism proof.

---

## 12. Final decision

**`READY_TO_PROPOSE_NEXT_WORKSTREAM`**

The 89-entry register is fully reconciled and preserved; the 59 + 30 accounting, F totals, runtime cross-labels and authorization cross-labels are verified; the dependency graph, feasibility matrix, candidate set and authorization matrix are complete; and a single primary workstream is recommended with bounded scope, validation and stop conditions. No closure status changed, no protected source was modified, and no mechanism is claimed resolved.

---

## Appendix A — File inventory

| # | File | Rows / coverage |
|---|---|---|
| 1 | `POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md` | This report |
| 2 | `01_UNRESOLVED_ITEM_MASTER.csv` | 89 rows × 19 columns |
| 3 | `02_UNRESOLVED_DEPENDENCY_GRAPH.csv` | 106 edges × 7 columns |
| 4 | `03_EVIDENCE_FEASIBILITY_MATRIX.csv` | 89 rows × 18 columns |
| 5 | `04_RESEARCH_WORKSTREAM_CANDIDATES.csv` | 8 rows × 18 columns |
| 6 | `05_NEXT_WORKSTREAM_RECOMMENDATION.md` | Recommendation |
| 7 | `06_RESEARCH_AUTHORIZATION_MATRIX.csv` | 27 rows × 11 columns |
| 8 | `MANIFEST.sha256` | 7 hashes |

## Appendix B — Next-step category definitions

- **C1 `STATIC_EXISTING_EVIDENCE`** — resolvable by re-analysis of static artifacts already produced and authorized for reading; no new extraction.
- **C2 `NEW_STATIC_ANALYSIS`** — resolvable by new static analysis/extraction under a separately authorized static workstream.
- **C3 `DOCUMENTATION_RECONCILIATION`** — resolvable by records/errata reconciliation; editing protected records needs separate authorization.
- **C4 `RUNTIME_OBSERVATION`** — requires an authorized runtime observation or test.
- **C5 `SAVE_FILE_ACCESS`** — requires explicit `.usa` authorization.
- **C6 `SCOPE_AUTHORIZATION`** — requires Phase 3.3/WP05 or another out-of-scope authorization.
- **C7 `EXTERNAL_ENVIRONMENT`** — requires an approved external renderer/tool.
- **C8 `RETAINED_NO_ACTION`** — already corrected, superseded, withdrawn or retained by design; no research action.

## Appendix C — Status preservation

| Record | Effective status | PCE-01 action |
|---|---|---|
| Phase 3 administrative closure | `ADMINISTRATIVE_CLOSURE_RECORDED` | Read-only; unchanged |
| WP01 | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | Read-only; unchanged |
| WP02 | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | Read-only; unchanged |
| WP03 | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | Read-only; unchanged |
| WP04 | `PARTIAL` | Read-only; unchanged |
| Formal research completeness | `PARTIAL` | Unchanged |
| Gate G09 | `PARTIAL` | Unchanged |
| 89-entry register | 89 entries | Preserved; derivative analysis only |

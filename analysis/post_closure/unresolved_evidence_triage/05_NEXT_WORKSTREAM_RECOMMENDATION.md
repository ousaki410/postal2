# PCE-01 Next Research Workstream Recommendation

**Document ID:** `PCE-01-REC-01`  
**Date:** 2026-12-11  
**Status:** `RECOMMENDATION_ONLY` — not authorized, not executed  
**Decision:** `READY_TO_PROPOSE_NEXT_WORKSTREAM`  
**Basis:** `06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` (89 entries), `01_UNRESOLVED_ITEM_MASTER.csv`, `02_UNRESOLVED_DEPENDENCY_GRAPH.csv`, `03_EVIDENCE_FEASIBILITY_MATRIX.csv`, `04_RESEARCH_WORKSTREAM_CANDIDATES.csv`, and the immutable Phase 3 administrative closure record.  
**Immutability:** This recommendation does not reopen Phase 3, does not create WP05 or Phase 3.3, does not change any closure status, and does not claim that any mechanism is resolved.

---

## 1. Recommendation

**Primary workstream: `PCE-WS-01` — Phase 2 / Phase 3 Semantic Claim Remapping.**

PCE-WS-01 is the highest-value, lowest-risk next research activity available under the current evidence and authorization posture. It is the only candidate that can be executed entirely from existing authorized records, with no runtime execution, no `.usa` access, no fresh UELib extraction, no out-of-scope CFG rebuild, and no protected-source modification. It addresses a cross-phase integrity defect that affects how every downstream claim is read, and it is bounded by explicit, reproducible row counts.

The five core register rows are:

| Global ID | Original ID | Classification | Precise question | Why it belongs here |
|---|---|---|---|---|
| `GUR-073` | `49 claims` | F5 `HISTORICAL_RECORD_DISCREPANCY` | Same-ID register rows are different claims (ID collision only). | The 49 same-ID collisions must be recorded as semantic mismatches, not treated as mappings. |
| `GUR-074` | `15 claims` | F5 `HISTORICAL_RECORD_DISCREPANCY` | No register row and no alternative mapping. | The 15 no-row claims need an explicit unmapped disposition or a documented alternative mapping. |
| `GUR-075` | `CLM-0047; CLM-0048; CLM-0058..CLM-0075` | F5 `HISTORICAL_RECORD_DISCREPANCY` | Twenty Phase 2 IDs absent from the 55-row register. | The 20 absent IDs must be reconciled against the 75-row matrix and the 55-row register. |
| `GUR-076` | `75 claims vs 55 register rows` | F5 `HISTORICAL_RECORD_DISCREPANCY` | Zero exact claim-text matches between matrix and register. | The zero-exact-match finding must be decomposed into exact, normalized and unmapped populations. |
| `GUR-083` | `5 CSV files` | F5 `HISTORICAL_RECORD_DISCREPANCY` | Register CSVs show row-width/status-column schema defects. | A schema-conformant derivative is needed before the 55-row register can be read reliably. |

`GUR-054` and `GUR-089` are supporting read-only records for count reconciliation; they are retained historical/FAIL records and are not selected for resolution. `GUR-077` is a supporting unit-separation check; it is likewise retained.

---

## 2. Why PCE-WS-01 dominates

The comparison below is qualitative. It uses no numerical productivity predictions and no scoring model.

| Candidate | Qualitative value | Qualitative risk | Authorization posture | Assessment |
|---|---|---|---|---|
| `PCE-WS-01` Phase 2 / Phase 3 semantic claim remapping | HIGH | LOW | New static/documentation charter; no special resource access | **Recommended.** Bounded, prerequisite-like, uses existing records only. |
| `PCE-WS-02` Native helper token mapping | HIGH | MEDIUM | Fresh static extraction authorization required | Strong alternative, but larger and carries irreducible helper-token ambiguity. |
| `PCE-WS-03` Player State / SaveGame serialization | HIGH | MEDIUM | New static charter; `.usa` boundary remains closed | High mechanism value, but depends on serializer/helper evidence and cannot cross the save-file boundary. |
| `PCE-WS-04` Actor lifecycle / PRI-GRI | MEDIUM | MEDIUM | New static charter; runtime confirmation deferred | Coherent but narrower; three items depend on PCE-WS-02 and the 30-claim aggregate may remain partial. |
| `PCE-WS-05` Day/travel static continuity | MEDIUM | HIGH | New static charter; many runtime handoffs | Broadest surface, highest coordination cost, several questions reduce to runtime ordering. |
| `PCE-WS-06` Runtime / save / scope campaign | HIGH ultimate | HIGH | Fresh runtime, `.usa` and scope authorization required | The only route to 16 blocked rows, but cannot start now and has the highest state-change risk. |
| `PCE-WS-07` Documentation integrity and rendering | MEDIUM | LOW | Fresh documentation/renderer authorization | Small parallel quick win; peripheral to core claim integrity, not dominant. |

PCE-WS-01 wins on risk-adjusted value because it is the only candidate whose inputs are already complete, whose scope is defined by exact row counts, and whose outputs can be validated without executing the game or touching protected state. It also creates the semantic baseline that PCE-WS-02, PCE-WS-03 and PCE-WS-04 will need in order to avoid inheriting the same ID-collision defect.

---

## 3. Scope

### 3.1 Selected for resolution (5 rows)

`GUR-073`, `GUR-074`, `GUR-075`, `GUR-076`, `GUR-083`.

### 3.2 Read-only supporting evidence (not selected for resolution)

`GUR-054` (WP03 stale manifest ledger), `GUR-077` (Integration C unit separation), `GUR-089` (historical FAIL ledger). These are read to validate counts and preserve the audit trail; they are not edited or reopened.

### 3.3 Explicitly excluded

- **Runtime/save/scope rows:** `GUR-002`, `GUR-004`, `GUR-012`, `GUR-013`, `GUR-031`, `GUR-032`, `GUR-048`, `GUR-049`, `GUR-058`, `GUR-059`, `GUR-060`, `GUR-071`, `GUR-078`, `GUR-079`, `GUR-084`, `GUR-085`. These belong to PCE-WS-06 and remain prohibited in PCE-01.
- **Mechanism rows assigned to other static candidates:** all PCE-WS-02, PCE-WS-03, PCE-WS-04 and PCE-WS-05 rows.
- **Documentation/rendering rows:** `GUR-064`, `GUR-069`, `GUR-072` belong to PCE-WS-07 and are not part of PCE-WS-01.
- **Retained rows:** `GUR-014`, `GUR-015`, `GUR-028`, `GUR-053`, `GUR-054`, `GUR-055`, `GUR-070`, `GUR-077`, `GUR-080`, `GUR-081`, `GUR-082`, `GUR-088`, `GUR-089`. These are corrected, superseded, withdrawn or intentionally retained; they are not reopened.

The selected scope is 5 rows. The candidate’s full accounting is 5 selected + 13 retained + 71 assigned to other candidates = 89, preserving the register.

---

## 4. Research questions

**RQ-01 — Inventory.** How many distinct Phase 2 claims exist under the 75-row `16_FINAL_CLAIM_EVIDENCE_MATRIX.csv`, and how many of them have a Phase 3 register row?

**RQ-02 — Same-ID collisions.** Of the 55 register rows, which are same-ID different-claim collisions, and what is the semantic relationship in each case?

**RQ-03 — No-row claims.** Which Phase 2 claims have no register row, and can any be mapped to an alternative Phase 3 evidence unit without changing the original claim ID?

**RQ-04 — Absent IDs.** Which 20 Phase 2 IDs are absent from the 55-row register, and what is the disposition of each: omitted, renamed, merged, or genuinely unmapped?

**RQ-05 — Text-level reconciliation.** What is the exact claim-text match count (currently zero), and what normalization or evidence-based mapping produces partial matches without name-only inference?

**RQ-06 — Schema defects.** Which verification-register CSVs have row-width or status-column defects, and what derivative schema repair is needed to make the 55-row register readable without editing the original?

**RQ-07 — Disposition confirmation.** Can the 6 `MAPPED` and 5 `PARTIALLY_MAPPED` dispositions in `04_PHASE2_CLAIM_SEMANTIC_MAPPING.csv` be confirmed, and what confidence and limitation should each carry?

---

## 5. Planned deliverables

The workstream would create a new, additive output root (proposed: `analysis/post_closure/phase2_phase3_claim_remapping/`) containing:

1. `01_PHASE2_CLAIM_INVENTORY.csv` — all 75 Phase 2 claims with original IDs, subsystem, claim type, source trace IDs and locators.
2. `02_SEMANTIC_MATCH_LEDGER.csv` — row-level Phase 2 → Phase 3 mapping with `MAPPED`, `PARTIALLY_MAPPED`, `UNMAPPED_ID_COLLISION`, `UNMAPPED_NO_REGISTER_ROW`, or `ABSENT` dispositions.
3. `03_ID_COLLISION_LEDGER.csv` — the 49 same-ID different-claim collisions with the semantic difference stated explicitly.
4. `04_ABSENT_ROW_LEDGER.csv` — the 20 absent IDs and their dispositions.
5. `05_SCHEMA_DEFECT_LEDGER.csv` — the verification-register schema defects and a derivative repair specification (not an edit to the original).
6. `06_COUNT_RECONCILIATION.csv` — exact reconciliation of 75 total, 55 present, 20 absent, 49 collisions, 15 no-row, 6 mapped, 5 partial, 0 exact text matches.
7. `PCE_WS01_REPORT.md` — methods, findings, residual ambiguities and handoffs.
8. `MANIFEST.sha256` — hashes of the preceding files, excluding itself.

---

## 6. Validation method

1. **Exact count reconciliation.** Demonstrate every count from the source rows, not from prior summaries: 75 Phase 2 claims; 55 register rows; 20 absent IDs; 49 same-ID collisions; 15 no-row claims; 6 `MAPPED`; 5 `PARTIALLY_MAPPED`; 0 exact claim-text matches.
2. **Original-ID preservation.** Every Phase 2 and Phase 3 claim ID must appear exactly as recorded. No ID may be reused, renumbered, merged or deleted.
3. **No name-only inference.** A mapping requires claim text, evidence locator, source trace IDs, or an explicit evidence relationship. Similar names or shared IDs alone are insufficient.
4. **Dual-entry reconciliation.** Two independent passes over the 75-row and 55-row sources; disagreements are recorded, not averaged.
5. **Schema check.** Every output CSV is checked for exact header, row width, unique IDs and UTF-8/LF consistency.
6. **Protected-source check.** Before/after SHA-256 verification of the four protected baselines and the closure record; any drift stops the workstream.
7. **Immutability check.** The 89-entry register, Phase 3 closure record, WP01–WP04 packages, Errata, Independent Acceptance chain and manifests remain byte-identical.

---

## 7. Authorization required

- A new **static/documentation workstream charter** limited to read-only analysis of existing Phase 2/Phase 3 artifacts and creation of new reconciliation artifacts under a new output root.
- **No runtime execution.**
- **No `.usa` access, creation or modification.**
- **No fresh UELib extraction.**
- **No out-of-scope CFG rebuild.**
- **No modification of Parser V2.1, the importer, original assets, closure records, WP01–WP04 packages, manifests, Errata, Independent Acceptance records, the 89-entry register, or protected baselines.**
- **No Phase 3 status update, reopening, WP05 creation or Phase 3.3 start.**

If a research question requires any of the above, the workstream must stop and hand the question to the relevant candidate (PCE-WS-02 for extraction, PCE-WS-06 for runtime/save/scope, PCE-WS-07 for documentation/rendering).

---

## 8. Stop conditions

1. Stop if a claim’s semantic equivalence cannot be established from text, locators, IDs and evidence relationships alone; record `AMBIGUOUS` or `UNMAPPED` rather than inferring.
2. Stop if a protected register, manifest, closure record or baseline would need to be edited.
3. Stop if the 75/55/20/49/15/6/5 counts cannot be reconciled exactly; report the discrepancy as a finding.
4. Stop if a question requires runtime observation, `.usa` access, fresh extraction or out-of-scope scope authorization; hand it off.
5. Stop if a proposed mapping depends on a shared ID or a similar name only.
6. Stop if the work would change any closure status or claim a mechanism is resolved.

---

## 9. Expected effect on the 89-entry register

- **Rows addressed:** up to 5 (`GUR-073`, `GUR-074`, `GUR-075`, `GUR-076`, `GUR-083`).
- **Register size:** unchanged at 89 entries. The register is not edited.
- **Mechanism claims:** none upgraded. The workstream would resolve documentation/traceability questions, not game mechanisms.
- **Closure status:** unchanged. WP01–WP03 remain `CLOSED_WITH_UNRESOLVED_EVIDENCE`; WP04 remains `PARTIAL`; formal research completeness remains `PARTIAL`; gate G09 remains `PARTIAL`.
- **Possible derivative output:** a recommendation to expand the Phase 3 claim register from 55 to 75 rows, or to record explicit unmapped dispositions, in a separately authorized errata. That recommendation is not an edit and does not change any effective status.
- **Residual:** some of the 5 rows may remain `PARTIAL` or `AMBIGUOUS` if semantic equivalence cannot be proven. The workstream must report that outcome honestly rather than force a mapping.

---

## 10. Why the alternatives are not selected first

- **PCE-WS-02** has high mechanism value and unlocks 11 F2 rows, but it needs fresh static extraction and may end in irreducible helper-token ambiguity. It is the strongest second workstream.
- **PCE-WS-03** is central to save persistence, but it depends on serializer-slot and helper evidence and cannot cross the `.usa` boundary. It should follow PCE-WS-01 and, in part, PCE-WS-02.
- **PCE-WS-04** is coherent but narrower; three items depend on helper reconstruction and the 30-claim aggregate may remain partial.
- **PCE-WS-05** covers 22 rows but is broad, multi-question and partly runtime-gated; it is not a bounded first step.
- **PCE-WS-06** is the only route to the 16 runtime/save/scope rows, but it is blocked by current authorization and carries the highest state-change risk.
- **PCE-WS-07** is a low-risk parallel quick win, but it addresses peripheral documentation and rendering gaps rather than core claim integrity.

---

## 11. Final decision

**`READY_TO_PROPOSE_NEXT_WORKSTREAM`**

The triage is complete, the 89-entry accounting is preserved, and a single primary workstream (`PCE-WS-01`) is recommended with an explicit scope, authorization boundary, validation method and stop conditions. No work has been executed, no mechanism is claimed resolved, and no closure status has changed.

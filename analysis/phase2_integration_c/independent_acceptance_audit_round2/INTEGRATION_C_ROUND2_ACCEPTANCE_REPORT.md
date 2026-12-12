# Integration C — Independent Acceptance Audit (Round 2)

**Audit scope:** `analysis/phase2_integration_c/conformance_remediation/` (21 remediation artifacts) — read-only, independent re-audit.
**Output directory:** `analysis/phase2_integration_c/independent_acceptance_audit_round2/`
**Deliverables:** 15 files — this report, 13 audit CSVs (`01`–`13`), and a 14-entry manifest covering the other 14 files.
**Conventions:** `PASS` / `PARTIAL` / `FAIL` / `NOT_VERIFIABLE`. The remediation author's claimed 27-PASS result is NOT reused; every claim is independently reproduced.

---

## 1. Preservation gate (read-only, verified before and after audit)

| Artifact | Required | Verified | Result |
|---|---|---|---|
| Integration A freeze | 33/33 | 33/33 | PASS |
| Integration B freeze | 28/28 | 28/28 | PASS |
| Integration B original | 27/27 | 27/27 | PASS |
| Integration C freeze | 38/38 | 38/38 | PASS |
| Prior independent audit manifest | 10/10 | 10/10 | PASS |
| Remediation manifest | 20/20 | 20/20 | PASS |
| Recorded source hashes | 22/22 | 22/22 unchanged | PASS |

No prior audit or remediation artifact was modified. All 21 remediation artifacts are present with unique `00`–`20` prefixes; the remediation manifest covers 20 files and excludes itself. `01_REMEDIATION_SOURCE_CATALOG.csv` (51 paths/sizes/SHA-256) independently matches.

---

## 2. Remediation inventory

- **21 files** in the remediation directory (14 CSV, 5 Mermaid `.mmd`, 1 Markdown report, 1 SHA-256 manifest).
- Unique `00`–`20` prefixes; no duplicates.
- Manifest (`20_REMEDIATION_SHA256_MANIFEST.sha256`) has 20 entries, covers all non-manifest files, excludes itself; all 20 manifest hashes match.
- See `01_ROUND2_ARTIFACT_INVENTORY.csv`.

---

## 3. Defect ledger (31 records) — round-2 re-audit

| Source | Count | Round-2 verdict |
|---|---|---|
| Prior-audit FAIL checks (IV-013…IV-056) | 15 | mostly RESOLVED |
| Prior-audit NOT_VERIFIABLE (IV-020, IV-050) | 2 | NOT_VERIFIABLE |
| Material discrepancies (MD-01…MD-14) | 14 | mostly RESOLVED / PARTIALLY_RESOLVED |
| **Total** | **31** | **21 RESOLVED / 8 PARTIALLY_RESOLVED / 2 NOT_VERIFIABLE** |

The 2 NOT_VERIFIABLE are IV-020 (property declaration as state write) and IV-050 (Mermaid not rendered). See `02_ROUND2_DEFECT_LEDGER_AUDIT.csv`.

---

## 4. Traceability audit (406 traces) — key result

Independent locator resolution was re-run over all 406 traces. The remediation's claimed locator distribution (**259 LOCATOR_RESOLVED / 52 SOURCE_RESOLVED / 93 LOCATOR_NOT_VERIFIABLE / 2 SOURCE_MISSING**) is **NOT reproducible**. Independent resolution yields:

| Independent locator status | Count |
|---|---|
| LOCATOR_RESOLVED | 298 |
| LOCATOR_RESOLVED_TEXT | 21 |
| SOURCE_RESOLVED | 7 |
| SOURCE_MISSING | 7 |
| NOT_VERIFIABLE | 73 |
| **Total** | **406** |

- **197/406 traces** disagree with the remediation's recorded locator status.
- `SOURCE_RESOLVED` is **not** treated as `LOCATOR_RESOLVED`.
- Trace claim support: 160 A traces use circular "Record X in …" pointers (not standalone claims); 27 B traces use descriptive locators with no exact code token; 29 2D and 29 2E-NPC traces are NOT_VERIFIABLE.

Round-2 trace verdict: **66 PASS / 138 FAIL / 202 NOT_VERIFIABLE**.

See `03_ROUND2_TRACEABILITY_AUDIT.csv`.

### Notable per-trace adjudications
- **TR-A-0154** (`CE-A-XS006`): locates the callee `Controller/InitPlayerReplicationInfo.uc:12-14`, **not** the `PostBeginPlay` caller call site (line 16). The edge claim is not pinned to the caller by this trace (caller site exists independently at `PostBeginPlay.uc:16`).
- **TR-A-0158** (`CE-A-D06`): locates `PostLogin` lines 31-33 (`RestartPlayer(NewPlayer)` call), **not** the `bDelayedStart` read at line 20. The edge claim "reads bDelayedStart" is not pinned to line 20 by this trace (read exists independently at `PostLogin.uc:20`).
- **TR-2G-W003/W004/W001**: remediation `SOURCE_RESOLVED` upgraded to `LOCATOR_RESOLVED` independently; corroborated by `P2Pawn/AddInventory.uc` (`currinv.Destroy()`) and `P2PowerupInv/HandlePickupQuery.uc` (`AddAmount(); return true;`).

---

## 5. Canonical graph (164 nodes, 75 edges)

**Node counts:** SYS 15 / OBJ 20 / FUN 82 / EVT 21 / STA 13 / BND 13 = 164 (matches). 164 unique node IDs; 0 dangling. 51 nodes have no primary trace (system-boundary/abstract nodes); 11 nodes have UNRESOLVED evidence; 102 fully resolve.

**Edge counts/certainty:** 61 CONFIRMED / 1 PARTIALLY_CONFIRMED / 5 INFERRED / 8 UNRESOLVED = 75. All 75 edges structurally valid (both endpoints resolve to declared nodes; all trace references resolve).

**Per-edge support (62 CONFIRMED/PARTIALLY_CONFIRMED):**
- 45 PASS — valid endpoints + at least one STRONG trace (line-resolved + claim-supported)
- 17 NOT_VERIFIABLE — all B-phase; independent locator NOT_VERIFIABLE (descriptive locators, no exact code token)
- 13 EXCLUDED — 5 INFERRED + 8 UNRESOLVED (`confirmed_architecture=NO`)

**Edge certainties:** 61 / 1 / 5 / 8 (CONFIRMED / PARTIAL / INFERRED / UNRESOLVED).

See `04_ROUND2_NODE_AUDIT.csv`, `05_ROUND2_CANONICAL_EDGE_AUDIT.csv`, `06_ROUND2_EDGE_TRACE_SUPPORT_AUDIT.csv`.

---

## 6. Temporal order (41 CONFIRMED temporal edges)

Every temporal `CONFIRMED` edge was reviewed; ordering inferred from connectivity or script order is **rejected**.

- 38 edges: CONFIRMED genuine (explicit before/after language or direct call site)
- 3 edges REJECTED as inferred-from-script-order: `CE-B-BE039A` (two state writes, no relative order), `CE-B-BE026B` (two operations, no relative order), `CE-B-BE019` (multiple restores, no relative order)

**Temporal statuses:** CONFIRMED 41 / PARTIAL 17 / UNKNOWN 13 / NOT_APPLICABLE 4 (matches).

See `07_ROUND2_TEMPORAL_ORDER_AUDIT.csv`.

---

## 7. Specialized graphs (9 / 11 / 18 / 14 = 52 rows)

| Graph | CSV rows | Raw edge refs | Unique edge IDs | Raw trace refs | Unique trace IDs |
|---|---|---|---|---|---|
| 05_EVENT_GRAPH | 9 | 11 | 11 | 9 | 9 |
| 06_STATE_GRAPH | 11 | 11 | 11 | 8 | 8 (3 dup) |
| 07_OBJECT_LIFECYCLE | 18 | 18 | 18 | 18 | 18 (2 dup) |
| 08_PERSISTENCE | 14 | 14 | 13 (1 dup) | 14 | 9 (5 dup) |

**The reported 54 canonical-edge references and 54 trace references are RAW occurrences, not unique IDs:** 54 raw edge refs = **44 unique edge IDs**; 54 raw trace refs = **35 unique trace IDs**. 54 ≠ 52 because 54 is an occurrence count. One duplicate edge ref (`CE-B-BE042A`) in the persistence graph.

All diagram endpoints resolve to declared nodes; 0 dangling trace refs; 0 bad edge refs.

See `08_ROUND2_SPECIALIZED_GRAPH_AUDIT.csv`.

---

## 8. Phase coverage (24 rows)

- 17 artifact rows + 7 phase-summary rows.
- 6 reported FULL (Integration A, Integration B + 4 artifact rows) but each has a locator gap (A: 169 traces → 161 locators / 160 claims; B: 46 → 44 / 42). **Full record coverage does not imply full locator resolution.**
- 18 SELECTED_PARTIAL (Phase 2D, 2E NPC/AI, 2E Weapons, 2F, 2G + 13 artifact rows) — explicitly selected-partial, not full.

See `09_ROUND2_PHASE_COVERAGE_AUDIT.csv`.

---

## 9. Unresolved units (populations NOT combined)

- **22 open questions** accepted as unit-specific: Integration A 7, Integration B 4, C-only 3, Phase 2G 8 (total 22).
- Phase 2D: 647 register rows / 632 unique class-property pairs / 15 duplicate pairs; **628 rejected** as an independent count.
- Phase 2E NPC/AI: 191 items (133 class refs + 49 state refs + 9 functions).
- Phase 2E Weapons/Combat: 9,631 items (8,036 `__NFUN_*` macro + 1,509 receiver + 86 call-token); **1778 unique** class/function pairs.
- Phase 2F: 5,479 items (5,438 `__NFUN_*` macro + 21 unresolved receiver + 20 lost signature); **1,183 unique** class/function pairs.
- Phase 2G: 8 open questions.
- Macro-token union: **143** distinct `__NFUN_*` strings (119 in 2E weapons + 135 in 2F, 111 overlap), **not 254**.
- Rejected mixed aggregates: **855 / 860 / 836** (mixed units; explicitly rejected).

See `10_ROUND2_UNRESOLVED_UNIT_AUDIT.csv`.

---

## 10. Diagrams (5 Mermaid files)

| Diagram | Nodes | Edges | Duplicates | CSV correspondence | Verdict |
|---|---|---|---|---|---|
| 14_EVENT_GRAPH.mmd | 21 | 9 | 0 | 9 vs 11 raw refs | PASS |
| 15_STATE_GRAPH.mmd | 17 | 11 | 0 | 11 vs 11 | PASS |
| 16_OBJECT_LIFECYCLE_GRAPH.mmd | 19 | 18 | 2 | 18 vs 18 | NOT_VERIFIABLE |
| 17_PERSISTENCE_GRAPH.mmd | 21 | 14 | 0 | 14 vs 14 | PASS |
| 18_CROSS_SYSTEM_ARCHITECTURE_GRAPH.mmd | 11 | 19 | 0 | 19 (N/A CSV) | PASS |

- All diagram endpoints resolve to declared nodes; 0 diagram-only edges; identifiers and endpoints consistent.
- `16_OBJECT_LIFECYCLE_GRAPH.mmd` has 2 duplicate edge refs → NOT_VERIFIABLE.
- **Rendering: NOT_VERIFIABLE** for all five diagrams — no approved local Mermaid renderer exists; no package installation or remote rendering was performed. Rendering stays NOT_VERIFIABLE unless an approved local renderer already exists.

See `11_ROUND2_DIAGRAM_AUDIT.csv`.

---

## 11. Remediation validation checks re-audit (28 checks)

The remediation claimed **27 PASS + 1 NOT_VERIFIABLE**. This result is **not reused**. Independent re-audit yields:

| Round-2 status | Count |
|---|---|
| PASS | 17 |
| PARTIAL | 8 |
| NOT_VERIFIABLE | 2 |
| FAIL | 1 |
| **Total** | **28** |

- **VC-11 FAIL:** remediation locator distribution `{259/52/93/2}` not reproducible; independent = `{298/21/7/7/73}`.
- **VC-25 / VC-27 NOT_VERIFIABLE:** rendering not performed; remediation's 27-PASS claim not reproduced.
- 8 checks PARTIAL (VC-12, VC-15, VC-17, VC-20, VC-22, VC-23, VC-24, VC-26).

See `12_ROUND2_REMEDIATION_VALIDATION_REAUDIT.csv`.

---

## 12. Final verdicts (14 fields)

| # | Dimension | Verdict |
|---|---|---|
| V-01 | INTEGRATION_A_FREEZE_INTEGRITY | PASS |
| V-02 | INTEGRATION_B_FREEZE_INTEGRITY | PASS |
| V-03 | INTEGRATION_C_ARTIFACT_CONFORMANCE | PARTIAL |
| V-04 | INTEGRATION_C_GRAPH_INTEGRITY | PARTIAL |
| V-05 | INTEGRATION_C_TRACEABILITY | FAIL |
| V-06 | INTEGRATION_C_EDGE_TRACE_SUPPORT | PARTIAL |
| V-07 | INTEGRATION_C_TEMPORAL_ORDER | PARTIAL |
| V-08 | INTEGRATION_C_SPECIALIZED_GRAPHS | PARTIAL |
| V-09 | INTEGRATION_C_PHASE_COVERAGE | PARTIAL |
| V-10 | INTEGRATION_C_UNRESOLVED_UNITS | PASS |
| V-11 | INTEGRATION_C_DIAGRAM_CONFORMANCE | PARTIAL |
| V-12 | INTEGRATION_C_DEFECT_LEDGER | PARTIAL |
| V-13 | INTEGRATION_C_REMEDIATION_CLAIMS | FAIL |
| V-14 | PHASE2_FINAL_ARCHITECTURE_READINESS | NOT_VERIFIABLE |

Full detail: `13_ROUND2_FINAL_VALIDATION_TABLE.csv`.

---

## 13. Failed / unverified criteria summary

- **V-05 TRACEABILITY FAIL:** only 66/406 traces PASS; remediation locator distribution not reproducible; 160 A traces use circular record pointers.
- **V-04/V-06 GRAPH/EDGE-SUPPORT PARTIAL:** 17 confirmed/partial edges NOT_VERIFIABLE (all B-phase descriptive locators); 10 rejected (supported only by non-line-resolved/missing locators).
- **V-07 TEMPORAL PARTIAL:** 3/41 CONFIRMED temporal edges rejected as inferred from script order.
- **V-08 SPECIALIZED GRAPHS PARTIAL:** 54 = raw occurrences (44 unique edges / 35 unique traces); 1 duplicate edge ref.
- **V-09 PHASE COVERAGE PARTIAL:** A/B FULL record coverage has locator gaps (full record coverage ≠ full locator resolution).
- **V-11 DIAGRAMS PARTIAL:** 1 diagram NOT_VERIFIABLE (duplicate edges); rendering NOT_VERIFIABLE.
- **V-12 DEFECT LEDGER PARTIAL:** IV-020 / IV-050 remain NOT_VERIFIABLE.
- **V-13 REMEDIATION CLAIMS FAIL:** claimed 27-PASS not reproduced (17 PASS / 8 PARTIAL / 2 NV / 1 FAIL).
- **V-14 ARCHITECTURE READINESS NOT_VERIFIABLE:** graph/traceability gaps preclude full acceptance. Phase 2 Final Architecture and Phase 3 NOT started.

---

## 14. Limitations

- Static, read-only audit; no game execution, saves, or runtime observation.
- Mermaid diagrams parsed textually; not rendered. No approved local renderer exists.
- Binary-level semantics and native function dispatch are not validated.
- Phase 2 Final Architecture and Phase 3 are **not** started or audited here.

---

## 15. Deliverables (15 files)

| # | File |
|---|---|
| 1 | `INTEGRATION_C_ROUND2_ACCEPTANCE_REPORT.md` (this report) |
| 2 | `01_ROUND2_ARTIFACT_INVENTORY.csv` |
| 3 | `02_ROUND2_DEFECT_LEDGER_AUDIT.csv` |
| 4 | `03_ROUND2_TRACEABILITY_AUDIT.csv` |
| 5 | `04_ROUND2_NODE_AUDIT.csv` |
| 6 | `05_ROUND2_CANONICAL_EDGE_AUDIT.csv` |
| 7 | `06_ROUND2_EDGE_TRACE_SUPPORT_AUDIT.csv` |
| 8 | `07_ROUND2_TEMPORAL_ORDER_AUDIT.csv` |
| 9 | `08_ROUND2_SPECIALIZED_GRAPH_AUDIT.csv` |
| 10 | `09_ROUND2_PHASE_COVERAGE_AUDIT.csv` |
| 11 | `10_ROUND2_UNRESOLVED_UNIT_AUDIT.csv` |
| 12 | `11_ROUND2_DIAGRAM_AUDIT.csv` |
| 13 | `12_ROUND2_REMEDIATION_VALIDATION_REAUDIT.csv` |
| 14 | `13_ROUND2_FINAL_VALIDATION_TABLE.csv` |
| 15 | `00_ROUND2_MANIFEST.sha256` (covers files 1–14, excludes itself) |

---

## Confirmation

No protected artifact (prior audit, remediation, freeze manifests, source hashes) was created, modified, or deleted during this audit. All 22 recorded source hashes were verified unchanged before and after the audit. Round-2 outputs are written only to `analysis/phase2_integration_c/independent_acceptance_audit_round2/`.

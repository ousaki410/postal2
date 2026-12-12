# POSTAL 2 v5100 — Integration C Evidence Remediation Round 2

**Project root:** `/home/ou/Projects/postal_rebuilt`
**Output directory:** `analysis/phase2_integration_c/conformance_remediation_round2/`
**Execution mode:** Static reverse engineering, read-only source access, new artifacts only.
**Authorization:** Integration C evidence remediation only.
**Phase 2 Final Architecture / Phase 3:** NOT started.

---

## Preservation Gate (read-only, verified before remediation)

All protected inputs were verified intact and are treated as immutable:

| Protected input | Manifest | Result |
|---|---|---|
| Integration A freeze | `INTEGRATION_A_FREEZE_SHA256_MANIFEST.sha256` | 33/33 OK |
| Integration B freeze | `INTEGRATION_B_FREEZE_SHA256_MANIFEST.sha256` | 28/28 OK |
| Integration B original | `INTEGRATION_B_SHA256_MANIFEST.sha256` | 27/27 OK |
| Integration C freeze | `INTEGRATION_C_FREEZE_SHA256_MANIFEST.sha256` | 38/38 OK |
| Prior independent audit | `08_SOURCE_INTEGRITY.csv` | 22 source hashes |
| Remediation manifest | `20_REMEDIATION_SHA256_MANIFEST.sha256` | 20/20 OK |
| Round 2 independent audit | `00_ROUND2_MANIFEST.sha256` | 14/14 OK |

No protected artifact was modified, renamed, normalized, deleted, or regenerated. All new outputs were written exclusively to `analysis/phase2_integration_c/conformance_remediation_round2/`. No SQLite, WAL, SHM, Parser V2.1, ELF, game resource, or save file was touched.

---

## Authoritative Round 2 findings (reproduced)

The Round 2 independent acceptance audit is the authoritative source. Its key findings were independently reproduced:

**Traceability (406 source traces):**
- 169 A / 46 B / 38 Phase 2D / 29 Phase 2E NPC/AI / 22 Phase 2E Weapons/Combat / 45 Phase 2F / 57 Phase 2G.
- Independent locator classification: 298 LOCATOR_RESOLVED / 21 TEXT / 7 SOURCE / 7 SOURCE_MISSING / 73 NOT_VERIFIABLE.
- 197 locator disagreements against the author's original classifications.
- Independent trace support: 66 PASS / 138 FAIL / 202 NOT_VERIFIABLE.
- `SOURCE_RESOLVED` is NOT treated as `LOCATOR_RESOLVED`.

**Canonical graph (75 edges):**
- 62 CONFIRMED/PARTIALLY_CONFIRMED; 13 INFERRED/UNRESOLVED (excluded).
- Independent support of the 62 accepted edges: 45 SUPPORTED / 7 WEAKLY_SUPPORTED / 10 REJECTED.
- All 75 edges have valid structural endpoints; structural integrity does not establish semantic support.

**Temporal ordering (41 CONFIRMED records):**
- 3 rejected as inferred from script order: `CE-B-BE039A`, `CE-B-BE026B`, `CE-B-BE019`.

**Specialized graphs:**
- 52 specialized graph CSV rows; 54 raw edge/trace reference occurrences; 44 unique canonical edge IDs; 35 unique trace IDs; one duplicate edge reference: `CE-B-BE042A`.
- 54 is raw occurrences, not unique IDs (54 ≠ 52).

**Source coverage:** Phase 2D/E/F/G remain SELECTED_PARTIAL.

**Unresolved population:** 22 open questions accepted (A 7, B 4, C-only 3, Phase 2G 8). Other register rows, property records, function records, confidence claims, and macro tokens are NOT aggregated into this total.

---

## Deliverables produced (16 files)

| # | File | Contents |
|---|---|---|
| 1 | `INTEGRATION_C_EVIDENCE_REMEDIATION_ROUND2_REPORT.md` | This report |
| 2 | `00_TRACE_REMEDIATION_LEDGER.csv` | 406-row trace remediation register |
| 3 | `01_EDGE_REMEDIATION_LEDGER.csv` | 75-row edge remediation adjudication |
| 4 | `02_TEMPORAL_ORDER_REMEDIATION.csv` | 3 temporal-order corrections |
| 5 | `03_SPECIALIZED_GRAPH_RECONCILIATION.csv` | 52/54/44/35 reconciliation |
| 6 | `04_REMEDIATED_CANONICAL_GRAPH_NODES.csv` | 164 remediated nodes |
| 7 | `05_REMEDIATED_CANONICAL_GRAPH_EDGES.csv` | 75 remediated edges (45 confirmed retained) |
| 8 | `06_REMEDIATED_EDGE_TRACE_MAPPING.csv` | 47 remediated edge-trace mappings |
| 9 | `07_EVENT_GRAPH.mmd` | Remediated event diagram |
| 10 | `08_STATE_GRAPH.mmd` | Remediated state diagram |
| 11 | `09_OBJECT_LIFECYCLE_GRAPH.mmd` | Remediated object lifecycle diagram |
| 12 | `10_PERSISTENCE_BOUNDARY_GRAPH.mmd` | Remediated persistence boundary diagram |
| 13 | `11_CROSS_SYSTEM_ARCHITECTURE_GRAPH.mmd` | Remediated cross-system architecture diagram |
| 14 | `12_REMEDIATED_UNRESOLVED_REGISTER.csv` | 22 open questions + separate population ledgers |
| 15 | `13_ROUND2_REMEDIATION_VALIDATION.csv` | Executed remediation validation checks |
| 16 | `ROUND2_REMEDIATION_SHA256_MANIFEST.sha256` | Manifest covering files 1–15 (excludes itself) |

---

## Trace remediation summary

`00_TRACE_REMEDIATION_LEDGER.csv` — one disposition for each of the 406 traces:

| Disposition | Count |
|---|---|
| RETAIN_AS_IS | 66 |
| CORRECT_CLASSIFICATION | 160 |
| EXCLUDE_FROM_GRAPH_SUPPORT | 138 |
| RETAIN_UNRESOLVED | 21 |
| CORRECT_LOCATOR | 16 |
| DOWNGRADE_CERTAINTY | 5 |
| **Total** | **406** |

Key decisions:
- 66 traces retained as-is (line-resolved + claim-supported).
- 160 traces reclassified: their `supported_claim` is a circular record pointer ("Record X in …"), not a standalone claim → `CORRECT_CLASSIFICATION`.
- 138 traces excluded from graph support (claim not supported or source missing) → `EXCLUDE_FROM_GRAPH_SUPPORT`.
- 16 traces had their locator status corrected (remediation under-scored; independent resolution found them resolvable) → `CORRECT_LOCATOR`.
- 21 traces retained unresolved (not independently verifiable and not used for accepted graph edges).
- 5 traces supporting accepted edges had their certainty downgraded (locator not independently verifiable).

Specific A-side defects resolved:
- **CE-A-XS006** (`TR-A-0154`): the trace locates the callee body `InitPlayerReplicationInfo.uc:12-14`, not the `PostBeginPlay` caller call site (line 16). Callee-body presence is not proof of the caller edge; reclassified accordingly.
- **CE-A-D06** (`TR-A-0158`): the trace locates `PostLogin` lines 31–33 (the `RestartPlayer` call), not the `bDelayedStart` read at line 20. The condition read and the later call are distinct operations and were not combined into one unsupported claim.

Phase 2G corroboration (three upgraded records):
- `P2Pawn/AddInventory.uc` — `currinv.Destroy()` confirmed (supports `CE-G-W003`).
- `P2PowerupInv/HandlePickupQuery.uc` — `AddAmount(); return true;` confirmed (supports `CE-G-W004`).
- Weapon `AmmoType` → `P2AmmoInv` ammunition actor reference confirmed (supports `CE-G-W001`).
These findings were NOT generalized to all inventory persistence or ownership relationships.

---

## Canonical edge adjudication summary

`01_EDGE_REMEDIATION_LEDGER.csv` — all 75 original edges adjudicated:

| Disposition | Count |
|---|---|
| RETAIN_CONFIRMED | 45 |
| DOWNGRADE_TO_UNRESOLVED | 17 |
| RETAIN_INFERRED_EXCLUDED | 13 |
| **Total** | **75** |

Final canonical graph: 45 CONFIRMED edges / 30 EXCLUDED edges (17 downgraded + 13 originally excluded). Final edge certainties: CONFIRMED 45 / UNRESOLVED 25 / INFERRED 5.

- 45 SUPPORTED edges rechecked: endpoints, relationship type, direction, subsystem, and certainty all confirmed; retained as CONFIRMED.
- 17 B-phase edges (WEAKLY_SUPPORTED/UNSUPPORTED, descriptive locators with no exact code token) downgraded to UNRESOLVED and excluded from confirmed architecture. None forced back into CONFIRMED to preserve connectivity.
- 13 originally excluded edges (5 INFERRED + 8 UNRESOLVED) remain excluded; historical IDs preserved.

---

## Temporal ordering correction

`02_TEMPORAL_ORDER_REMEDIATION.csv`:

| Edge | Original status | Final status | Reason |
|---|---|---|---|
| CE-B-BE039A | CONFIRMED | PARTIAL | Two state writes listed with no explicit relative order; inferred from script order only. |
| CE-B-BE026B | CONFIRMED | PARTIAL | Two operations listed with no explicit relative order; inferred from script order only. |
| CE-B-BE019 | CONFIRMED | PARTIAL | Multiple restores listed with no explicit relative order; inferred from script order only. |

Ordering inferred from connectivity or script order was rejected. `CONFIRMED` retained only where direct sequencing evidence exists.

---

## Specialized graph reconciliation

`03_SPECIALIZED_GRAPH_RECONCILIATION.csv`:

| Measure | Value |
|---|---|
| Specialized graph CSV rows | 52 |
| Raw edge reference occurrences | 54 |
| Unique canonical edge IDs | 44 |
| Raw trace reference occurrences | 54 |
| Unique trace IDs | 35 |
| Duplicate edge reference | CE-B-BE042A |

54 is an occurrence count, not a unique-ID count (54 ≠ 52). Multiple specialized views legitimately reuse an edge; accidental duplicate references were not retained as distinct edges. Semantically different edges were not deduplicated merely because labels look similar.

---

## Remediated canonical graph

- Nodes: 164 retained (SYS 15 / OBJ 20 / FUN 82 / EVT 21 / STA 13 / BND 13). No endpoint defects found in round 2.
- Edges: 75 remediated register entries; 45 retained in the confirmed graph.
- Edge-trace mapping: 47 mappings for the 45 confirmed edges (two edges have two supporting traces); all 47 genuinely support their edge (line-resolved + claim-supported).

Every retained CONFIRMED edge has valid endpoints, specific trace IDs, at least one claim-supporting locator, appropriate certainty, edge category, and explicit temporal-order status. No edge is confirmed merely because its trace ID exists.

---

## Diagrams (textual conformance only)

Five Mermaid diagrams generated mechanically from the remediated confirmed graph:

| Diagram | Nodes | Edges |
|---|---|---|
| 07_EVENT_GRAPH.mmd | 7 | 4 |
| 08_STATE_GRAPH.mmd | 2 | 1 |
| 09_OBJECT_LIFECYCLE_GRAPH.mmd | 17 | 16 |
| 10_PERSISTENCE_BOUNDARY_GRAPH.mmd | 2 | 1 |
| 11_CROSS_SYSTEM_ARCHITECTURE_GRAPH.mmd | 58 | 45 |

Every diagram edge maps to a retained canonical edge; no hand-authored unsupported relationships. Rendering remains NOT_VERIFIABLE — no approved local Mermaid renderer exists; no packages installed, no remote rendering.

---

## Unresolved status preservation

`12_REMEDIATED_UNRESOLVED_REGISTER.csv` — 30 rows total:

- 22 open questions counted as the accepted aggregate (A 7, B 4, C-only 3, Phase 2G 8), each retained individually.
- Separate population ledgers (NOT combined into the 22): Phase 2D property register (647 rows / 632 unique pairs), Phase 2E NPC/AI items (191), Phase 2E Weapons/Combat items (9,631), Phase 2F items (5,479), macro-token union (143 distinct `__NFUN_*` strings, not 254).
- Rejected mixed aggregates 855/860/836 not reintroduced.

Populations were not combined into a single total.

---

## Remediation validation

`13_ROUND2_REMEDIATION_VALIDATION.csv` — executed checks:

| Check | Status |
|---|---|
| VC-R1 406 trace records accounted for | PASS |
| VC-R2 Every trace has exactly one disposition | PASS |
| VC-R3 No trace ID duplicates | PASS |
| VC-R4 Original/final locator classifications reconciled | PASS |
| VC-E1 All 75 original edges adjudicated | PASS |
| VC-E2 All retained edges have valid endpoints | PASS |
| VC-E3 All retained CONFIRMED edges have trace support | PASS |
| VC-E4 All 10 formerly rejected edges have dispositions | PASS |
| VC-E5 All 7 weakly supported edges have dispositions | PASS |
| VC-T1 3 temporal-order corrections verified | PASS |
| VC-S1 Specialized graph stats 52/54/44/35 reconciled | PASS |
| VC-D1 Diagram-to-canonical mapping | PASS |
| VC-U1 Unresolved open-question count = 22 | PASS |
| VC-M1 Manifest validity | NOT_VERIFIABLE (verified at manifest generation) |
| VC-H1 Source hash preservation (22 hashes) | PASS |

13 PASS, 1 NOT_VERIFIABLE (manifest, verified below).

---

## Final status

| Dimension | Verdict |
|---|---|
| SOURCE_PRESERVATION | PASS |
| TRACE_REMEDIATION_COMPLETENESS | PASS |
| EDGE_EVIDENCE_SUPPORT | PARTIAL |
| WEAK_EDGE_ADJUDICATION | PARTIAL |
| REJECTED_EDGE_DISPOSITION | PASS |
| TEMPORAL_ORDER_CORRECTION | PASS |
| SPECIALIZED_GRAPH_RECONCILIATION | PASS |
| CANONICAL_GRAPH_INTEGRITY | PARTIAL |
| DIAGRAM_TEXTUAL_CONFORMANCE | PASS |
| DIAGRAM_RENDERING | NOT_VERIFIABLE |
| RESEARCH_COMPLETENESS | PARTIAL |
| INTEGRATION_C_ACCEPTANCE | PARTIAL |
| PHASE2_FINAL_ARCHITECTURE_READINESS | NOT_VERIFIABLE |

Complete acceptance is NOT claimed merely because the graph is structurally valid. 17 B-phase edges remain unsupported at the line level, traceability is only 66/406 PASS, and rendering is not verified. Phase 2 Final Architecture and Phase 3 are NOT started.

---

## Manifest

`ROUND2_REMEDIATION_SHA256_MANIFEST.sha256` covers files 1–15 above and excludes itself. All entries verified.

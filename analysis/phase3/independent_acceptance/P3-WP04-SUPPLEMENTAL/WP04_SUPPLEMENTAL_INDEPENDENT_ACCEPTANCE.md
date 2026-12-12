# P3-WP04 Supplemental Independent Acceptance Audit

**Audit target:** `analysis/phase3/acceptance_errata/P3-WP04/` (7 files)
**Overall supplemental audit status:** `PARTIAL`
**Mode:** Independent, read-only, evidence-first. No audited directory was modified; this audit's outputs are confined to `analysis/phase3/independent_acceptance/P3-WP04-SUPPLEMENTAL/`. Errata conclusions were treated as claims to test, never as evidence.

Manifest correctness, content correctness, and evidence support were scored separately throughout: the errata manifest verifies perfectly, most errata content is evidence-supported, and two scope/wording defects plus standing runtime gaps keep the overall status at PARTIAL.

## A. Artifact and baseline integrity (01)

Errata directory: exactly 7 files; `MANIFEST.sha256` covers the other 6, excludes itself, and every hash recomputes. All 5 CSVs parse with unique headers, uniform widths, unique IDs (ERR-T ×10, TB ×8, D ×18) and legal enums. Originals unchanged: WP03 31 files, WP04 23, first audit 15 — all hashes identical to the errata-initial snapshot; WP04 and first-audit manifests verify fully. DB/ELF/Parser V2.1/disassembly baselines match. **One pre-existing FAIL (SV06):** the WP03 manifest itself has 2 stale entries (`20_EVIDENCE_TRACEABILITY.csv`, WP03 report) predating the documented reconciliation appends. Current file contents are stable since WP04 generation, so this is historical manifest staleness, not new tampering and not an errata defect.

## B. TriggersArr correction — PASS

Independently opened `RemovePersistanceForNewDay.uc` (27 lines, `c1117be9…6399`): line 16 is `WindowsArr.Remove(0, WindowsArr.Length)`; `WindowsArr.Remove` occurs only there (other clears lines 13–15); **`TriggersArr` occurs 0 times** in the whole file. Historical false assertions located verbatim: WP03 traceability rows 45/48 (TR-WP03-042/C044, TR-WP03-045/C047) and the three preflight addenda. The errata correctly separates `NO_CLEAR_IN_THIS_FUNCTION` (governing) from `RETENTION_UNPROVEN`, and a text search confirms it never upgrades function-local absence into a global “no clear path anywhere” claim. No unauthorized system-wide search was performed to force a retention conclusion.

## C. WP03 trace-count reproduction — measured values PASS; historical 45/30 FAIL

Independent recount (header excluded, 48 lines total): **47 data rows; 44 unique trace IDs; 0 empty; duplicates TR-WP03-042/043/044 ×2; TR-WP03-040 absent; 34 distinct non-empty `unique_evidence_group` values; 47 unique claim IDs; max trace suffix 45.** Verdicts: *45* is reproducible **only as the maximum-suffix endpoint**, not as a distinct-ID count. *30* is **not reproducible under any documented rule** (two undocumented candidate filters arithmetically yield 30 — first-41-row prefix, and excluding 3 integrity groups + `UE-HELPERS` — but neither is documented in WP03/preflight sources, so neither was adopted). The audit does **not** claim the historical computation was impossible under some unstated rule; it claims only that no documented rule reproduces it, which is exactly how the errata marks it (`NOT_REPRODUCIBLE`). D13 correctly separates historical-claim status (FAIL), current measured result (47/44/34), and correction status (measured governs); the audit concurs and retains the FAIL record.

## D. Tick branch matrix — instructions PASS; one scope-wording FAIL (TB-04 effect)

Every sampled instruction address (26 sites) was verified verbatim in the disassembly, and vtable targets were re-read from the ELF (`+0xd8 → Browse`, `+0xdc → LoadMap`).

| Branch | Audit | Note |
|---|---|---|
| TB-01 `?RESTART` compare/je | PASS | Operands/target exact; runtime entry not inferred. |
| TB-02 restart prep → jmp 0x81dd594 | PASS | Join confirmed; map-field semantics rightly left partial. |
| TB-03 `+0x128` split → 0x81ddda8 | PASS | Read/test/jne exact; downstream correctly PARTIAL. |
| TB-04 FURL + Browse +0xd8 + clear | PARTIAL | Instructions PASS; effect sentence overbroad globally (see TB-09). |
| TB-05 pre-staged routing | PASS | Empty-vs-empty paradox independently confirmed; PARTIAL justified. |
| TB-06 pending entry/vcall +0x70 | PASS | Null gate and tick call exact. |
| TB-07 Success/SentJoin/FilesNeeded | PASS | Conjunction and convergence target exact. |
| TB-08 LoadMap call 0x81ddc52 | PASS | Args/provenance exact; runtime success not claimed. |
| TB-09 scope (audit-added) | PARTIAL | Tick has exactly one `+0xdc` vcall; **Browse body has two internal LoadMap vcalls** (0x81d387b/UnGame.cpp:1213, 0x81d3d3c/UnGame.cpp:1179); whole-binary direct LoadMap calls: none. |

Precise ruling on the disputed sentence: *“staged requests are consumed via Browse; LoadMap is reached only via the Pending sub-path”* is **strictly true scoped to Tick-internal callsites** (TB-08 is Tick's only LoadMap vcall), but **false as a global statement**, because the Browse body invoked by the staged path internally vcalls LoadMap. The errata's TB-04/report effect wording needs that scope qualifier. This is a wording/scope defect (SV13 FAIL), not an instruction error; the underlying branch model otherwise stands. No other Tick LoadMap path was found; Browse-internal conditions were not reconstructed (scope limit stated).

## E. Acceptance disposition review (18 items)

Audit statuses agree with the errata on all 18 (05 CSV): PASS ×8, PARTIAL ×4 (D06 Tick coverage, D09 PostTravel interpretation, D12 day ordering, D18 completeness), NOT_VERIFIABLE ×4 (D10 runtime order, D11 RPC delivery, D16 rendering, D17 runtime success — explicitly **not upgraded**, as required), FAIL ×2 (D13/D14 historical claims). D06 correctly remains PARTIAL after the new matrix (downstream TB-03/TB-05 semantics still partial, plus the TB-09 scope qualifier). For D13/D14 the audit adds an independent ruling without deleting history: **historical FAIL stands; the corrected current conclusions (47/44/34; NO_CLEAR_IN_THIS_FUNCTION + RETENTION_UNPROVEN) are accepted as governing.** WP04 overall remains **PARTIAL**, correctly, and nothing in this supplemental audit upgrades it (no runtime order, RPC delivery, LoadMap success, rendering, or absence-of-symbol promotion was granted).

## F. Validation and final status

Supplemental validation (06, 18 checks): **PASS 13, FAIL 4, NOT_VERIFIABLE 1**. The FAILs are SV06 (historical WP03 manifest staleness), SV10/SV11 (historical 45/30 claims — validations of the claims, already recorded as D13 FAIL), and SV13 (TB-04 effect scope wording). None overturns the errata's three core corrections, each of which independently reproduced.

**Final supplemental audit status: `PARTIAL`** — the errata's TriggersArr correction, WP03 recount, and Tick instruction-level matrix are evidence-supported and accepted; acceptance is withheld from full PASS because (a) the TB-04 effect statement needs the Tick-scope qualifier (Browse-internal LoadMap vcalls exist), (b) the WP03 manifest carries two stale historical entries, and (c) runtime order/delivery/success, rendering, and several mechanism items remain legitimately NOT_VERIFIABLE/PARTIAL. This supplemental result is an evidence audit only; it is not runtime mechanism verification, and **WP04 remains PARTIAL**.

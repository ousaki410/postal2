# P3-WP04 Scope Correction Addendum — SV13 Remediation

**Final status:** `SCOPE_CORRECTION_COMPLETE_WITH_UNRESOLVED_EVIDENCE`
**Mode:** Static evidence correction, additive-only. Outputs confined to `analysis/phase3/acceptance_errata/P3-WP04-SCOPE-CORRECTION/` (8 files). No historical WP03/WP04/errata/audit file, manifest, database, ELF, Parser, or disassembly baseline was modified; no `.usa` access, no game/runtime execution, no Browse/full-engine CFG reconstruction.

## A. SV13 claim correction (01)

Historical overbroad statement: errata TB-04 effect text and report §5, read without scope limit — “LoadMap only via Pending sub-path.” Three scope levels are now distinguished and claimed separately:

- **`TICK_FUNCTION_LOCAL`** — within `UGameEngine::Tick` only, exactly one LoadMap vcall exists (`0x81ddc52`), on the Pending-gate sub-path (TB-07/TB-08); staged zero-items requests dispatch Browse via `+0xd8` (`0x81dd631`). This scoped claim is **CONFIRMED** (SC-02).
- **`BROWSE_IMPLEMENTATION_LOCAL`** — the Browse function body contains **two** LoadMap vcalls (SC-03, §B below), registered independently.
- **`TRAVEL_SUBSYSTEM_WIDE`** — exhaustiveness is **NOT_VERIFIABLE** (SC-05/E06); no other callers were enumerated and none are claimed absent.

The historical FAIL is retained in the delta (§E); the corrected current statement is scope-limited (SC-01 `REMEDIATED_BY_SCOPE_CORRECTION`).

## B. Browse LoadMap callsites (02) and Tick relation

Both callsites re-verified at instruction level inside `UGameEngine::Browse` (`0x81d31a0`–`0x81d4170`, next symbol `Init`), receiver = Browse this, vtable `+0xdc` → LoadMap (ELF-confirmed), with **no merging** of the two sites:

- **BROWSE-CS1 — `UnGame.cpp:1179`, instruction `0x81d3d3c`.** Preceded by block-local FURL construction (copy-ctor `0x81d3d0d`); block-entry condition before `0x81d3cb0` **not reconstructed (PARTIAL)**. Following flow: zero return → `0x81d3fda`; non-zero → FURL assign.
- **BROWSE-CS2 — `UnGame.cpp:1213`, instruction `0x81d387b`.** Explicit precondition on this edge: `FURL::IsLocalInternal()` (`0x81d3826`) non-zero, else `je 0x81d3a48` skips the call. Following flow: `setne` success flag, loop back to `0x81d3380`. The precondition is recorded as a static edge condition only — runtime satisfaction is not asserted.

**Tick `+0xd8` relation: CONFIRMED by address identity, not by name.** ELF read: `UGameEngine` vptr (`symbol 0x847cca0 + 8`) slot `+0xd8` = **`0x81d31a0`** = `UGameEngine::Browse` = the exact start of the function containing both callsites. Tick loads that slot at `0x81dd5c9` and calls it at `0x81dd631`. The warned-against inference (same name ⇒ same function) was **not** used; equality is proven by address. Per-session traversal of either internal branch remains runtime data.

## C. Three-level travel call matrix (03)

Edges: **E01** Tick→Browse (+0xd8, `CONFIRMED_VCALL`/dispatch-target), **E02** Tick Pending→LoadMap (+0xdc, confirmed), **E03/E04** Browse→LoadMap at CS1/CS2 (confirmed vcalls), **E05** Tick-staged→Browse→LoadMap composite (`PARTIALLY_RESOLVED` — both hops confirmed, per-session internal branch unknown), **E06** subsystem-wide enumeration (`RELATION_NOT_VERIFIED` — explicitly not claimed). TB-04's final scope is therefore: *Tick-local staging consumption via Browse dispatch, with Browse-internal LoadMap edges E03/E04 registered; no exclusivity beyond Tick.* TB-09 is superseded as a scope question by E01–E06 and carries no global claim.

## D. WP03 historical manifest discrepancy (04)

Two stale entries, both located, neither repaired (original manifest untouched):

- **WP03-STALE-01** `20_EVIDENCE_TRACEABILITY.csv`: historical `2091841a…66ec9` → current `6f55570a…38912`. Cause **CONFIRMED_APPEND**: preflight documents the 4 appended reconciliation rows; current file has 47 rows.
- **WP03-STALE-02** WP03 report: historical `944a91a6…b995` → current `86107b55…aa4c`. Cause **CONFIRMED_EDIT**: preflight documents the statistics-correction update.

No relocation (same paths, files present); hashes comparable; contents stable across WP04/errata/supplemental/this-addendum snapshots (no tampering indication). Impact: WP03 manifest verifies 28/30; WP03 acceptance history is unaffected beyond this documentation defect, and the preflight statement that WP03 manifest checksums were “unchanged” is itself inaccurate for these two entries.

## E. Acceptance disposition delta (05)

Additive delta only; the historical 18-item matrix is untouched. **D06** remains PARTIAL (scope qualifier added; not auto-upgraded). **D13/D14** historical FAILs retained with corrected governing values. **SV13** recorded `REMEDIATED_BY_SCOPE_CORRECTION` with its historical FAIL preserved in the same row's history fields. **TB-09** PARTIAL (callsites confirmed; composite partial; subsystem-wide NOT_VERIFIABLE). **WP03-MANIFEST** FAIL (historical staleness). Runtime gaps were not upgraded anywhere. **WP04 overall remains `PARTIAL`.**

## F. Validation (06, 17 checks)

PASS 17, FAIL 0, NOT_VERIFIABLE 0 — executed independently: authorized-files-only directory, both callsites located and unmerged, `+0xd8` relation verified by address, TB-04 scope-limited, TB-09 non-exclusive, both stale entries located, WP03 manifest and all historical matrices unmodified, legal enums, unique IDs, header/width integrity, manifest correctness/self-exclusion, zero protected-hash drift (mismatches: []), no `.usa`/runtime access.

**Final status: `SCOPE_CORRECTION_COMPLETE_WITH_UNRESOLVED_EVIDENCE`.** SV13 is remediated as a scoped statement; the unresolved remainder (per-session branch traversal, CS1 block entry, subsystem-wide enumeration, runtime order/delivery/success, rendering) is carried explicitly and WP04 acceptance is **not** upgraded.

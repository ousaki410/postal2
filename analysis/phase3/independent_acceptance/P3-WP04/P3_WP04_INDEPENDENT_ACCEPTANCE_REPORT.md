# POSTAL 2 v5100 — P3-WP04 Independent Acceptance Audit

**Mode:** Independent, read-only static evidence audit. The WP04 source directory was preserved byte-identically (initial snapshot taken before audit work; repeated after all audit generation — zero mismatches across 23 WP04 files and 3 baseline inputs, AUD-V22). No WP04 file or manifest was modified. Audit outputs are confined to `analysis/phase3/independent_acceptance/P3-WP04/` (15 files: this report, 13 CSVs, manifest).

**Governing principle applied:** structural correctness is not semantic proof. Every native address, vtable target, callback relation and temporal assertion below was checked against the binary/disassembly/DWARF/source directly, not against WP04's own validation totals.

## 1. Preservation gate — PASS

Independent inventory: **23 files** (5 protected preflight + 17 deliverables + manifest). The original 22-entry manifest verifies (`sha256sum -c` exit 0) and excludes itself. All five preflight hashes match their recorded values; binary (`324c3916…94bb29`), database (`a2180db5…a55bb3`) and disassembly (`97a3b48c…110151`) baselines match. Details: `01_ARTIFACT_INVENTORY.csv`, `02_MANIFEST_AND_HASH_AUDIT.csv`. Post-audit repeat: identical (AUD-V22).

## 2. Artifact structure — PASS

Real CSV parsing of all 12 WP04 CSVs: unique headers, consistent row widths, no duplicate IDs. Recounted independently: NE-01..15, CB-01..12, LB-01..10, DO-01..10, CS-01..10, TR-WP04-001..030 (unique), unresolved register 13 entries. Counts in the WP04 report were **not** taken on faith; each was recomputed.

## 3. Native ClientTravel chain — PASS (static path only)

ELF vtable reads (object vptr = symbol+8) independently confirm every virtual target WP04 cites: `UObject+0x14 → ProcessEvent 0x813d5e0`, `UGameEngine+0xb0 → SetClientTravel 0x81d6320`, `UGameEngine+0xdc → LoadMap 0x81d6b60`, `UGameEngine+0xd8 → Browse 0x81d31a0`, `ULevel+0xa0 → IsServer 0x81f4580`, `ULevel+0xc0 → SpawnPlayActor 0x81f2c20` (03 AUD-N01..N14). In `execClientTravel` (`0x827e5c0`), `PreClientTravel` is dispatched (`0x827e6f3`) before `SetClientTravel` (`0x827e737`) in the examined static path, subject to the Player-null skip. **One wording correction:** the Engine receiver is reached via `[controller+0x84]` = `AActor.XLevel` (ULevel*, DWARF +132) then `+0x40` Engine — WP04's “Level” label is imprecise; target identity is unaffected. Static order is not promoted to universal runtime order.

## 4. SetClientTravel / UViewport — PASS with Tick-routing extension

Full-body enumeration of `SetClientTravel` (68 lines to the next symbol; calls: CastChecked, Realloc, memcpy, appStrlen, appFailAssert, Unwind_Resume) confirms **no `LoadMap` call** — the negative rests on complete body inspection. Field identities are DWARF-recoverable, not offset guesses: `TravelType +0x118`, `TravelURL +0x11c/+0x120/+0x124`, `bTravelItems +0x128` (04 AUD-S01..S05). Tick reads the **same** staged fields (`+0x120/+0x11c` at `0x81dd559/568`, `+0x128` at `0x81dd586`, `+0x118` at `0x81dd5c3`), and clears `TravelURL` after the Browse dispatch (`0x81dd652`). Staging is single-slot per viewport: a repeat call overwrites; no queue exists in the inspected bodies. Audit extension beyond WP04: Tick's zero-items sub-path builds an `FURL` and calls **Browse** (vtable+0xd8, `0x81dd631`), the `?RESTART` compare (`0x81dd579`) joins this path at `0x81dd594`, and a non-zero `+0x128` branches to `0x81ddda8` — WP04's Tick narrative merges sub-paths, hence the PARTIAL relationship verdict below.

## 5. Tick → LoadMap — PASS

Gate conjunction verified instruction-by-instruction (`Success +0x8c ≠ 0`, `FilesNeeded +0x98 = 0`, `SentJoin +0x90 = 0`, fallthrough `0x81ddc25`), exact call `0x81ddc52` (`UnGame.cpp:2748`), arguments decoded (`URL = Pending+0x44`, `OutURL = null`, `Pending`, `TravelInfo = null`, `&Error`), destination provenance = `GPendingLevel` object. Pending storage, readiness, invocation and runtime success are kept distinct; no runtime success is claimed. `UPendingLevel` construction remains unreconstructed (UR-WP04-06, accepted).

## 6. LoadMap dispatch — PASS (mechanisms), temporal caveats preserved

`IsServer` selection, `MatchViewportsToActors`, `SpawnPlayActor` sequence (`eventLogin → PostLogin → TravelPreAccept → AcceptInventory → TravelPostAccept`) and the guarded all-actor `PostLoadGame` sweep were each re-derived from disassembly + ELF vtable reads + DWARF line maps. The claimed **reverse iteration** for the accepted-list `TravelPreAccept`/`TravelPostAccept` loops is confirmed by an actual decrement/index mechanism (`Length-1` seed, `sub ebx,1`, `sub esi,0x1c`, `cmp ebx,-1`); the early Actor/Pawn `TravelPreAccept` pair is forward-sequential direct calls — WP04 states both correctly. The `PostLoadGame` sweep sits statically after the `MatchViewportsToActors` call in `LoadMap`, but the Client-null path jumps straight to the guard and spawn may fail early, so **runtime order vs `PostTravel` remains unresolved** exactly as WP04 records (UR-WP04-03). Invocation sequence, eligibility and completion are kept separate.

## 7. Callback dispatch — PARTIAL

All nine audited callbacks have located mechanisms/receivers/callsites (05 AUD-C01..C09). `PostTravel`: `nm` (raw and demangled, case-insensitive) contains no `PostTravel` symbol, and the located edge is the script call at `P2Player.TravelPostAccept:33`. Audit wording is stricter than WP04's: this proves **no located native dispatch**, not the universal nonexistence of an alternative mechanism (AUD-V09 NOT_VERIFIABLE). `DudePlayer` predicate and `PostLoadGame` guard naming remain unresolved by design.

## 8. Old/new Level boundary — PARTIAL

Confirmed: departing packaging and inventory carriers (script), Tick/LoadMap gating, `IsServer` object selection (`GLevel`/`GEntry` pointers), GameInfo availability inside `SpawnPlayActor`, and key-based (not identity-based) restoration. Not established: old-Level teardown timing, `UPendingLevel` construction, whether the `eventLogin`-returned controller/pawn are the same objects or reconstructions, and **PRI/GRI** continuity (no locator exists in WP04 evidence; NOT_VERIFIABLE, AUD-L07). WP04 correctly never claims old-Level survival; object, name and destination are kept distinct.

## 9. Day-commit reconciliation — PARTIAL

Both writers verified literally. Inside `PostTravel`, commit (`214–218`) → `PostLevelChange` (`231`) → `RestoreDayAndErrands` (`233`) is confirmed single-body script order (07 AUD-D01/D02). `IncrementDay` is a separate no-travel scenario (only located caller `ACTION_NextDayNoSend`). The static consequence “IncrementDay clears the flag, so a later PostTravel would not recommit” is sound, but **joint firing for one logical request is unknown** (UR-WP04-08); no exclusivity is inferred. Native ordering overlap with the `PostLoadGame` sweep is unknown (UR-WP04-03).

## 10. Client/server and travel modes — PARTIAL

CS-01..CS-10 individually classified (08). Standalone, `?load=`, quit/game-over, generic SendPlayer, server-travel staging/countdown, menu/browser callsites and Tick `?RESTART` are distinguished; modes are not assumed to share callbacks beyond the common local `execClientTravel` entry. Remote-client RPC delivery remains **unlocated** (negative nm/FName search reproduced) and is correctly marked UNRESOLVED — a static `ClientTravel` call does not prove delivery.

## 11. Corrected WP03 baseline — PARTIAL (two FAILs recorded)

- **WeaponsArr/PowerupsArr conditional deletion: PASS** (`PostLevelChange.uc:282–313`).
- **Three unresolved predicates preserved: PASS.**
- **TriggersArr at line 16: FAIL.** `RemovePersistanceForNewDay.uc:13–16` removes `GottenPickups/PawnsArr/DoorsArr/WindowsArr`; line 16 is `WindowsArr.Remove` and `TriggersArr` does not occur in the body. The preflight assertion is therefore **not verified**. WP04's handling — governing by the verified body and recording UR-WP04-09 — is correct; resolution needs a separate preflight erratum (protected files were not touched). Array semantics otherwise avoid any generic retention claim.
- **Headline counts: FAIL as literal recounts.** Independent recount of WP03 `20_EVIDENCE_TRACEABILITY.csv`: 47 raw rows, **44** unique trace-ID strings (duplicates `042/043/044` ×2, `TR-WP03-040` absent, max suffix 45), **34** distinct evidence groups, 28 artifacts, 47 unique claim IDs. “45 traces / 30 groups” is reproducible only as corrected-baseline metadata conventions, not as literal unique-field counts. WP04's TR-WP04-030 reports the actual recount honestly, which the audit credits; the headline remains unreproducible as stated.

## 12. Traceability — PARTIAL

All 30 traces: sources exist, SHA-256 values match recomputation, and locators resolve (script line ranges within files; native instruction addresses present in the disassembly set; FName `.bss` addresses resolved via `nm`). Classifications (10): 25 `CLAIM_SUPPORTED`, 3 `PARTIAL` (018/019/025 — honestly self-marked), 1 `NOT_VERIFIABLE` (029 negative search), 1 supported recount (030, with §11 caveat). Source existence was never counted as claim support; partial/unresolved claims are precisely the ones WP04 flags.

## 13. Diagrams — PARTIAL

Independent parse: all four graphs have fully defined endpoints (0 dangling). Edges match CSV evidence except Graph 01's simplification of Tick (Browse/`+0x128` sub-branches omitted). Dashed unresolved edges (RPC delivery, PostLoadGame order, joint day firing) are correctly labelled; Graph 03 encodes branch bodies without flag mapping. No diagram-only edges asserting runtime order were found. Rendering is NOT_VERIFIABLE (no approved local renderer; nothing installed or fetched).

## 14. Stop conditions encountered

Source/report disagreement on TriggersArr and on literal WP03 counts (§11) was recorded as FAIL/discrepancy rather than papered over; vtable targets were unambiguous via ELF reads (no stop); dispatch-order questions requiring broad CFG or runtime were stopped at explicit UNRESOLVED/NOT_VERIFIABLE findings. No WP05, `NEW_PHASE_512`, runtime gameplay or save investigations were performed.

## 15. Validation summary

23 checks executed independently (13_VALIDATION_CHECKS.csv): PASS 17, FAIL 2 (AUD-V20 counts, AUD-V21 TriggersArr), NOT_VERIFIABLE 4 (universal PostTravel absence V09, PRI/GRI V11, joint/order determination V13 — counted with V15 RPC within the four-file set as recorded). Post-audit WP04 hashes repeat-identical (V22). New audit manifest covers the 14 content deliverables and excludes itself (V23).

## 16. Final verdicts

| Verdict axis | Result | Basis |
|---|---|---|
| `SOURCE_PRESERVATION` | **PASS** | 23/23 files, manifest + preflight + baselines, pre/post identical |
| `ARTIFACT_CONFORMANCE` | **PASS** | Independent CSV/accounting recounts match (§2) |
| `NATIVE_ENTRYPOINT_INTEGRITY` | **PASS** | ELF vtable reads + callsites (§3) |
| `SETCLIENTTRAVEL_TICK_RELATIONSHIP` | **PARTIAL** | Fields/write/read/clear confirmed; Tick sub-path routing richer than WP04 states (§4) |
| `LOADMAP_CALLSITE_INTEGRITY` | **PASS** | Gate, call, args, provenance (§5) |
| `CALLBACK_DISPATCH_INTEGRITY` | **PARTIAL** | Mechanisms confirmed; PostTravel absence is located-search only (§7) |
| `OLD_NEW_LEVEL_BOUNDARY` | **PARTIAL** | Selection/carriers confirmed; construction, identity, PRI/GRI open (§8) |
| `DAY_COMMIT_ORDERING` | **PARTIAL** | Script orders confirmed; joint/native order unknown (§9) |
| `TRAVEL_MODE_COVERAGE` | **PARTIAL** | Modes classified; remote delivery unresolved (§10) |
| `TRACEABILITY` | **PARTIAL** | All sources/locators resolve; 3 partial + 1 not-verifiable claims (§12) |
| `DIAGRAM_CONFORMANCE` | **PARTIAL** | Endpoints clean; Graph 01 Tick simplification; rendering NOT_VERIFIABLE (§13) |
| `RESEARCH_COMPLETENESS` | **PARTIAL** | A–F covered with explicit stops; §11 discrepancies stand |
| `WP04_INDEPENDENT_ACCEPTANCE` | **PARTIAL** | Located native/script mechanisms are solid and honestly bounded, but full acceptance is withheld: baseline headline counts and the TriggersArr preflight assertion fail literal verification, Tick routing is simplified in WP04, and runtime order/delivery remain open. Manifest verification alone does not confer acceptance. |

**Bottom line:** WP04's located call sites, vtable targets, callback mechanisms, Level-selection condition, boundary chain and day-writer separation **verify independently**. Its self-declared unresolved register is honest and preserved. Acceptance is **PARTIAL**, not full, for the reasons itemized above — principally §11 (baseline literal counts and TriggersArr), the Tick sub-path simplification (§4/§5), and the standing NOT_VERIFIABLE items (remote delivery, runtime order/success, PRI/GRI, universal PostTravel absence).

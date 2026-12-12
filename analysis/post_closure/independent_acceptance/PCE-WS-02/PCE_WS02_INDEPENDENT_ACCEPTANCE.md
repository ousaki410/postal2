# PCE-WS-02 — Independent Acceptance Audit Report

**Audit target:** `analysis/post_closure/native_helper_mapping/PCE-WS-02/` (11 frozen originals; read-only; not modified)
**Audit output root:** `analysis/post_closure/independent_acceptance/PCE-WS-02/`
**Audit date:** 2026-12-11
**Mode:** Evidence-only independent audit; no game execution, no `.usa` access, no network testing, no fresh UELib extraction, no parser modification, no full CFG reconstruction, no whole-ELF disassembly dump. PCE-WS-02's own 57/57 validation ledger is NOT accepted as independent evidence.

**Overall status:** `PARTIAL` (bounded irreducible gaps remain: LoadMap exact local name, `AActor+0xd0/+0xd4` field identity, native inventory transfer, global `__NFUN_*` token-space coverage).

---

## 1. Overall status

PCE-WS-02 is evidence-complete for the proven 14-token family and is independently reproduced as **PARTIAL**: all 14 token identities are CONFIRMED_NATIVE_MAPPING (declaration `native(N)` + `GNatives` registration index `N` + slot pointing to the matching `exec` function all agree), but five GURs retain bounded, irreducible gaps (`+0xd0/+0xd4` field identity, native inventory transfer, LoadMap exact local name, general token-space coverage). No register or status edit was performed; Phase 3 remains administratively closed.

Audit disposition: 6 CONFIRMED_NATIVE_MAPPING / 5 PARTIALLY_RESOLVED / 0 BLOCKED across the 11 GUR targets; 0 new FAILs.

---

## 2. The 14 mappings (token identity chain)

All 14 in-scope tokens independently confirmed: each v5100 decompiled declaration has `native(N)` at line 10, and each `GNatives` registration immediate equals `N`, writing to a `.data` slot whose 32-bit value is the matching `exec` function address. ELF `nm` independently confirms all 14 registration-slot symbols and all 14 exec-function symbols at the reported addresses.

| Token | Identity | Operator / function | Native index | GNatives index | Slot (registered value) | Registered exec |
|-------|----------|---------------------|--------------|----------------|-------------------------|-----------------|
| 114 | UObject::execEqualEqual_ObjectObject | `==` (object) | 114 / 0x72 | 0x72 | 0x085581c0 -> 0x08137b80 | 0x08137b80 |
| 119 | UObject::execNotEqual_ObjectObject | `!=` (object) | 119 / 0x77 | 0x77 | 0x085581b8 -> 0x08137d20 | 0x08137d20 |
| 123 | UObject::execNotEqual_StringString | `!=` (string) | 123 / 0x7b | 0x7b | 0x08558220 -> 0x0813ed20 | 0x0813ed20 |
| 124 | UObject::execComplementEqual_StringString | `~=` (string) | 124 / 0x7c | 0x7c | 0x08558218 -> 0x0813ee90 | 0x0813ee90 |
| 129 | UObject::execNot_PreBool | `!` (negation) | 129 / 0x81 | 0x81 | 0x08558678 -> 0x0812fd10 | 0x0812fd10 |
| 130 | UObject::execAndAnd_BoolBool | `&&` (conjunction) | 130 / 0x82 | 0x82 | 0x08558660 -> 0x0812ffc0 | 0x0812ffc0 |
| 132 | UObject::execOrOr_BoolBool | `||` (disjunction) | 132 / 0x84 | 0x84 | 0x08558650 -> 0x081301b0 | 0x081301b0 |
| 150 | UObject::execLess_IntInt | `<` (int) | 150 / 0x96 | 0x96 | 0x085585c0 -> 0x081312b0 | 0x081312b0 |
| 153 | UObject::execGreaterEqual_IntInt | `>=` (int) | 153 / 0x99 | 0x99 | 0x085585a8 -> 0x081315b0 | 0x081315b0 |
| 154 | UObject::execEqualEqual_IntInt | `==` (int) | 154 / 0x9a | 0x9a | 0x085585a0 -> 0x081316b0 | 0x081316b0 |
| 279 | AActor::execDestroy | Actor.Destroy() | 279 / 0x117 | 0x117 | 0x0855aac4 -> 0x0827a0e0 | 0x0827a0e0 |
| 281 | UObject::execIsInState | IsInState() | 281 / 0x119 | 0x119 | 0x085580b0 -> 0x08136220 | 0x08136220 |
| 313 | AActor::execDynamicActors | DynamicActors iterator | 313 / 0x139 | 0x139 | 0x0855ab54 -> 0x0827ad70 | 0x0827ad70 |
| 530 | AController::execRemoveController | RemoveController() | 530 / 0x212 | 0x212 | 0x0855a6c4 -> 0x081badd0 | 0x081badd0 |

Registration mechanics independently confirmed: `GRegisterNative` at `0x0813cff0`; default handler `0x08136ff0`; table base `0x85995c0`; 8-byte entries; writes the registered function-pointer pair at `base + index*8`. `_GLOBAL__sub_I_GNatives` at `0x0810f0e0` performs the 14 bounded registration calls.

Suffix proof: `suffix N == native(N) == GNatives index N` holds **individually for the 14 tokens only**, by two-record agreement (declaration + registration). No global `__NFUN_*` suffix rule is claimed; suffix alone is not evidence; tokens are not merged by numeric similarity (e.g. 155 outside scope).

---

## 3. Native index / GNatives verification

- All 14 declaration files independently confirm line 10 `native(N)` with the claimed operator/function identities.
- ELF `nm` independently confirms all 14 registration-slot symbols and all 14 claimed exec-function symbols at the reported addresses; slot `.data` values read directly point to the claimed exec targets (not merely nearby same-name symbols).
- All 14 `GRegisterNative(index, slot)` calls verified in the bounded `_GLOBAL__sub_I_GNatives` window `0x0810f0e0–0x08112600`: index immediate stored, then `mov [esp+4], slot`, then `call 0x0813cff0`.
- `GRegisterNative` mechanics confirmed: function at `0x813cff0`, default handler `0x8136ff0`, table base `0x85995c0`, 8-byte entries, writes pointer pair at `base + index*8`.
- Per-token callsite/registration evidence independently documented (placeholder occurrence lines, declaration, registration window, exec symbol).

---

## 4. 158 occurrence reconciliation

Independently recomputed directly from the 11 source files: **158 in-scope `__NFUN_N__` placeholder occurrences** across 60 inventory rows, exactly matching PCE-WS-02. Breakdown by source file:

| Source file | In-scope occurrences |
|-------------|----------------------:|
| Controller/Destroyed.uc | 9 |
| Actor/LostChild.uc | 0 (native dispatch, no placeholder) |
| Actor/Destroy.uc | 0 (native body, no placeholder) |
| DudePlayer/TravelPostAccept.uc | 10 |
| P2Player/TravelPostAccept.uc | 11 |
| P2GameInfoSingle/PostTravel.uc | 25 |
| GameState/PostLevelChange.uc | 44 |
| GameState/PreLevelChange.uc | 39 |
| P2GameInfoSingle/CheckForErrandCompletion.uc | 6 |
| P2GameInfoSingle/WillPlayerBeDivertedHome.uc | 7 |
| GameInfo/ProcessServerTravel.uc | 7 |
| **Total** | **158** |

(267 total `__NFUN_*` placeholders in the same 11 files; 109 are out-of-scope tokens.) GUR-022 and GUR-025 confirmed native-body-only zero-occurrence scope (OCC-007, OCC-008 zero rows).

---

## 5. `__NFUN_132__` = `||`

**CONFIRMED.** `__NFUN_132__` is `UObject::execOrOr_BoolBool` (boolean disjunction `||`), not equality or `&&`. GNatives REG-007 registers index 0x84 -> slot `0x08558650` -> exec `0x081301b0` (`UObject::execOrOr_BoolBool`). DudePlayer.TravelPostAccept line 16 contains two nested `132` calls that are left-associative `||`: `checkg == None || checkg.TheGameState == None || (checkg.TheGameState.bFirstLevelOfDay && !checkg.bLoadedSavedGame)`.

---

## 6. LostChild out-param / receiver

**CONFIRMED.** In `ULevel::DestroyActor` window `0x081f0e55–0x081f0e8e`: `[esp+0x34] = ebx` sets the destroyed Actor as the out-parameter; `esi = [ebx+0x74]` is `Actor->Owner` (the receiver); FName global `0x086373d0` = `LostChild` (literal at `0x08460c1a`, constructed at `0x081c4436`, stored at `0x081c444f`); `FindFunctionChecked` at `0x081f0e72`; `ProcessEvent` via `[vtable+0x14]` at `0x081f0e8e`. Handler body and runtime effect remain out of scope.

---

## 7. `AActor::Destroy` Projectors vs Touching

**CONFIRMED (Projectors) / REJECTED (Touching loop).** `AActor::Destroy` at `0x0818c2b0`: the loop `0x0818c304–0x0818c390` walks a `TArrayNoInit<FProjectorRenderInfo*>` at `AActor+0x13c` (data) / `+0x140` (count), decrements each element refcount, frees zero-refcount elements via GMalloc vtable+8, then `FArray::Remove` at `0x08145700`. There is **no access to `Touching` at `+0xbc`** anywhere in the body. `0x0818c3bb` is a GMalloc heap free of `[Actor+0xd4]`, **not** a second loop; followed by a free of `[Actor+0xd0]` at `0x0818c3e7`, field zeroing, `KTermActorKarma` at `0x08313c50`, and `UObject::Destroy` at `0x081512f0`.

`+0xd0/+0xd4` field identity remains **NOT_VERIFIABLE**: DWARF declares `INT LightingTag`/`ActorTag` at offsets 208/212, while the code frees them as pointers. Reconciling INT-vs-pointer usage requires separate authorization.

---

## 8. LoadMap guard semantics and exact local name

**CONFIRMED (semantics) / NOT_VERIFIABLE (exact local name).** `UGameEngine::LoadMap` guard `[ebp-0x48bc]`: load at `0x081dca8d`; test at `0x081dca9e`; zero skips the sweep to `0x081dcbc4`; nonzero iterates `GLevel` actors via `[Level+0x2c]/[Level+0x30]`, `FindFunctionChecked` with FName global `0x086371b4` (`ENGINE_PostLoadGame`), `ProcessEvent` at `0x081dcaf6`. Guard set `0` at `0x081dc717`; set `1` at `0x081dcf3a` on path `0x081dcf20` gated by `test BYTE PTR [eax+0x36c],0x4` at `0x081db676`. Semantics: nonzero enables the all-actor `PostLoadGame` sweep.

The exact DWARF local name is **NOT_VERIFIABLE**: `bLoadedSavedGame` and `MapParent` alias the same `fbreg -18628` slot in overlapping ranges at the dispatch PC. The guard must be referred to by stack slot `[ebp-0x48bc]`, not by an asserted variable name.

---

## 9. 11 GUR dispositions (answered / partially answered / unanswered)

| GUR | Disposition | Question status | Summary |
|-----|-------------|-----------------|---------|
| GUR-019 | CONFIRMED_NATIVE_MAPPING | ANSWERED | `__NFUN_530__` = `AController::execRemoveController`; guard `Role < ROLE_Authority`; `PRI.Destroy()` |
| GUR-022 | CONFIRMED_NATIVE_MAPPING | ANSWERED | Out-param = destroyed Actor; receiver = `Actor->Owner` |
| GUR-025 | PARTIALLY_RESOLVED | PARTIALLY_ANSWERED | Loop = Projectors cleanup at `+0x13c/+0x140`; `+0xd0/+0xd4` NOT_VERIFIABLE |
| GUR-029 | CONFIRMED_NATIVE_MAPPING | ANSWERED | First-level predicate `bFirstLevelOfDay && !bLoadedSavedGame` reconstructed (with two outer null guards) |
| GUR-036 | CONFIRMED_NATIVE_MAPPING | ANSWERED | Seven token targets: `130=&&`, `114=object==`, `119=object!=`, `129=!`, `154=int==`, `279=Actor.Destroy`, `281=IsInState` |
| GUR-056 | CONFIRMED_NATIVE_MAPPING | ANSWERED | `__NFUN_129__` polarity = negation (`!`) |
| GUR-057 | CONFIRMED_NATIVE_MAPPING | ANSWERED | Exact line-16 compound predicate; P2Player line 37 is a different, simpler guard |
| GUR-061 | PARTIALLY_RESOLVED | PARTIALLY_ANSWERED | Pending-level ctor/layout bounded; native inventory transfer NOT_VERIFIABLE |
| GUR-062 | PARTIALLY_RESOLVED | PARTIALLY_ANSWERED | Guard semantics confirmed; exact local name NOT_VERIFIABLE |
| GUR-066 | PARTIALLY_RESOLVED | PARTIALLY_ANSWERED | 14-token family mapped; general token space not inventoried |
| GUR-086 | PARTIALLY_RESOLVED | PARTIALLY_ANSWERED | 14 target tokens proven; global `__NFUN_*` map remains open |

Distribution: **6 ANSWERED / 5 PARTIALLY_ANSWERED / 0 UNANSWERED** — matching 6 CONFIRMED_NATIVE_MAPPING / 5 PARTIALLY_RESOLVED / 0 BLOCKED.

Token identity is kept separate from GUR-mechanism resolution: confirming `__NFUN_N__` identity does **not** automatically resolve the originating GUR mechanism (e.g., GUR-061/GUR-062 remain PARTIAL despite their tokens being confirmed). `CONFIRMED_NATIVE_MAPPING`, `CONFIRMED_CALLSITE_ONLY` (0 tokens), and `PARTIALLY_RESOLVED` are kept separate.

---

## 10. Unresolved native inventory transfer

**NOT_VERIFIABLE.** `UPendingLevel::UPendingLevel` at `0x0830bf90` (ctor/layout bounded) and `UNetPendingLevel::InternalConstructor` at `0x0830df30` are independently bounded; the only direct `UPendingLevel` base-ctor call found is `0x08302f2c` inside `UDemoPlayPendingLevel::UDemoPlayPendingLevel`; `LoadMap` receives a `UPendingLevel*` parameter. The general construction caller/factory path and the population writers were not fully traced. Script carriers in `PostTravel.uc` are adjacent context, not proof of native transfer. Deep dataflow requires separate authorization.

---

## 11. Global suffix limits

**No global `__NFUN_*` suffix rule.** `suffix N == native(N) == GNatives index N` is proven individually for the 14 tokens only, by declaration + registration agreement. The remaining token space (10,847 `__NFUN_*` files) was not inventoried; no numeric-similarity token merging; no name/string-only mapping; no suffix-only inference outside the proven family. `GUR-066`/`GUR-086` remain PARTIAL with the global map open.

---

## 12. Manifest / validation

- Exactly 10 audit artifacts produced under `analysis/post_closure/independent_acceptance/PCE-WS-02/` (this report + `01`–`08` CSVs + `MANIFEST.sha256`).
- `MANIFEST.sha256` covers the first nine files (this report + `01`–`08`) and **excludes itself**; total directory file count is exactly 10.
- All 57 PCE-WS-02 reported validation checks independently reproduced: 57/57 PASS, 0 discrepancies, 0 new FAILs. Categories distinguished: file integrity (3), manifest (3), report (6), schema (17), scope (12), honesty (5), baseline (7), governance (2).
- File integrity, source identity, mapping correctness, semantic correctness, and independent reproduction all confirmed.

---

## 13. Baselines and governance

- 4/4 protected baselines MATCH: database `a2180db5…`; ELF `324c3916…`; Parser V2.1 `4246ec91…`; WP03 disassembly `97a3b48c…`.
- 89-entry GUR register unchanged at 89 rows; no register/status edit.
- PCE-WS-01 unchanged: manifest 9/9, 10 deliverables, status `PASS`.
- Phase 3 remains administratively closed: WP01–WP03 `CLOSED_WITH_UNRESOLVED_EVIDENCE`, WP04 `PARTIAL`, closure `P3-AC-2026-12-10` unchanged; no status/register edit permitted.
- PCE-WS-02 scope honored: read-only static analysis, bounded ELF windows only; no prohibited operations performed.

---

## 14. New FAILs

**0 new FAILs.** PCE-WS-02 reported 57/57 validation rows PASS; independent reproduction confirms 57/57 with no discrepancies. No new FAILs introduced by this audit.

---

## 15. Recommended next research (requires separate authorization)

1. **`AActor+0xd0/+0xd4` field identity** (GUR-025): reconcile DWARF `INT LightingTag`/`ActorTag` (offsets 208/212) with the pointer-free usage at `0x0818c3bb`/`0x0818c3e7`; requires deeper DWARF-to-code type analysis.
2. **Native inventory transfer path** (GUR-061): trace the general `UPendingLevel` construction caller/factory and population writers; resolve the `TravelInv`/`GameState` native transfer across the level boundary; requires deep dataflow beyond bounded windows.
3. **LoadMap exact local name** (GUR-062): disambiguate `bLoadedSavedGame` vs `MapParent` at `fbreg -18628` via fuller DWARF location-list resolution at the dispatch PC.
4. **Global `__NFUN_*` token-space coverage** (GUR-066/GUR-086): extend inventory beyond the 14-token family to the remaining `__NFUN_*` files; requires separate token-space authorization.
5. Handler bodies and runtime effects (GUR-022 LostChild handler; GUR-019 `RemoveController` side effects; branch reachability for GUR-029/GUR-057) require runtime/`.usa` or execution evidence, which is outside this audit's authorization.

---

## Audit artifacts produced (exactly 10 files)

1. `PCE_WS02_INDEPENDENT_ACCEPTANCE.md` — this report
2. `01_ARTIFACT_INTEGRITY.csv` — PCE-WS-02 11-original integrity verification
3. `02_TARGET_ROSTER_AND_COVERAGE.csv` — 11 targets, 14 tokens, 158 occurrences, 60 inventory rows
4. `03_NATIVE_IDENTITY_CHAIN_REVIEW.csv` — per-token identity chain (occurrence, declaration, native(N), GNatives, exec, ELF, callsite)
5. `04_CRITICAL_CORRECTION_REVIEW.csv` — seven critical corrections reviewed
6. `05_HELPER_DECISION_REVIEW.csv` — per-token decisions (categories kept separate)
7. `06_GUR_DISPOSITION_REVIEW.csv` — 11 GUR dispositions (answered/partial/unanswered)
8. `07_VALIDATION_REPRODUCTION.csv` — 57 reported checks independently reproduced
9. `08_GOVERNANCE_AND_BASELINE_REVIEW.csv` — baselines and governance
10. `MANIFEST.sha256` — covers files 1–9, excludes itself

**Manifest verification:** 9/9 covered-file hashes match; `MANIFEST.sha256` self-excluded; directory contains exactly 10 files.

**No protected records modified:** PCE-WS-02 originals untouched; Phase 3 WP01–WP04, 89-entry register, closure records, PCE-WS-01, and protected baselines all unchanged.

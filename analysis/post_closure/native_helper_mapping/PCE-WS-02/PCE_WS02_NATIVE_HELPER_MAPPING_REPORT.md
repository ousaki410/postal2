# PCE-WS-02 — Native Helper Token and Decompiler Reconstruction Mapping

**Completion status:** `MAPPING_COMPLETE_WITH_UNRESOLVED_HELPERS`

**Date:** 2026-12-11

**Scope:** The 11 PCE-01 F2 `DECOMPILER_HELPER_AMBIGUITY` targets assigned to PCE-WS-02:

`GUR-019`, `GUR-022`, `GUR-025`, `GUR-029`, `GUR-036`, `GUR-056`, `GUR-057`, `GUR-061`, `GUR-062`, `GUR-066`, `GUR-086`.

**Mode:** Read-only static analysis. Existing decompiled sources, the existing SQLite database, existing Phase 3 records, and bounded ELF windows (`readelf`, `objdump`, `nm`, `addr2line`, local disassembly) only. No fresh UELib extraction, no Parser V2.1/importer edit, no full CFG rebuild, no whole-ELF disassembly dump, no game execution, no `.usa` access, no network test, and no protected-record edit.

---

## 1. Executive result

PCE-WS-02 is complete with explicit unresolved helper boundaries.

- **11/11 targets** received a status, a decision, and an evidence boundary.
- **14/14 in-scope helper tokens** received a `CONFIRMED_NATIVE_MAPPING` decision.
- **158 bounded placeholder occurrences** were inventoried across the 11 target source files.
- **6 targets** are fully confirmed: `GUR-019`, `GUR-022`, `GUR-029`, `GUR-036`, `GUR-056`, `GUR-057`.
- **5 targets** are partially resolved with bounded gaps: `GUR-025`, `GUR-061`, `GUR-062`, `GUR-066`, `GUR-086`.
- **0 targets** are fully blocked.

The decisive result is that the 14 target tokens are now **provable identities**, not guesses. For each token, the v5100 decompiled Core/Engine declaration contains a `native(N)` line and the ELF `GNatives` initialization registers the same index `N` to a slot that points to the matching `exec` function. The numeric suffix equals the native index **within this proven 14-token family only**. No global suffix rule is claimed.

Phase 3 remains administratively closed. WP01–WP03 remain `CLOSED_WITH_UNRESOLVED_EVIDENCE`, WP04 remains `PARTIAL`, and closure `P3-AC-2026-12-10` is unchanged. No Phase 3, WP01–WP04, 89-entry register, PCE-01, or PCE-WS-01 record was modified.

---

## 2. Method and evidence grade

### 2.1 Target roster and token scope

The target roster is the authoritative `PCE-WS-02` row in `analysis/post_closure/unresolved_evidence_triage/04_RESEARCH_WORKSTREAM_CANDIDATES.csv` (`item_count = 11`). The token scope is the explicit union named by those target issues and by the bounded occurrence set:

`114`, `119`, `123`, `124`, `129`, `130`, `132`, `150`, `153`, `154`, `279`, `281`, `313`, `530`.

The scope was not expanded to the other seven F2 rows and was not extended to adjacent tokens such as `152` or `155`. Tokens were not merged by numeric similarity.

### 2.2 Two independent identity records

For each token, the identity was accepted only when two records agreed:

1. **Declaration record:** the v5100 decompiled package contains `native(N)` on the helper declaration (line 10 in every in-scope declaration file).
2. **Registration record:** `_GLOBAL__sub_I_GNatives` at `0x0810f0e0` calls `GRegisterNative(int, FNativeFuncPtr&)` at `0x0813cff0` with the immediate index `N` and a slot variable whose initialized 32-bit value is the address of the matching `exec` function.

The numeric suffix `N` in `__NFUN_N__` is therefore corroboration, not the sole basis. Every in-scope token has both declaration and registration evidence. The registration window was bounded to the `GNatives` initializer; no whole-ELF disassembly dump was produced.

### 2.3 Occurrence inventory boundary

The occurrence inventory covers the 11 target source files named by the register and workstream evidence:

- `Controller/Destroyed.uc` (GUR-019)
- `Actor/LostChild.uc` (GUR-022; native dispatch, no placeholder)
- `Actor/Destroy.uc` (GUR-025; native body, no placeholder)
- `DudePlayer/TravelPostAccept.uc` (GUR-029/036/057)
- `P2Player/TravelPostAccept.uc` (GUR-036/057/066 context)
- `P2GameInfoSingle/PostTravel.uc` (GUR-061 context)
- `GameState/PostLevelChange.uc` (GUR-036/066)
- `GameState/PreLevelChange.uc` (GUR-036/066)
- `P2GameInfoSingle/CheckForErrandCompletion.uc` (GUR-056)
- `P2GameInfoSingle/WillPlayerBeDivertedHome.uc` (GUR-056)
- `GameInfo/ProcessServerTravel.uc` (GUR-062/066 context)

The inventory contains **158 occurrences**. It is not an inventory of all `__NFUN_*` files in the decompiled tree, and the remaining `10,847` `__NFUN_*` files were not mapped.

---

## 3. Proven token identities

| Token | Identity | Native index | Declaration | GNatives index store / call | Slot variable | Registered exec |
|---|---|---:|---|---|---|---|
| `__NFUN_114__` | `UObject::execEqualEqual_ObjectObject` (`==`, object) | 114 / `0x72` | `…/Object/EqualEqual_ObjectObject.uc:10` | `0x081109ff` / `0x08110a0b` | `0x085581c0` | `0x08137b80` |
| `__NFUN_119__` | `UObject::execNotEqual_ObjectObject` (`!=`, object) | 119 / `0x77` | `…/Object/NotEqual_ObjectObject.uc:10` | `0x08110a18` / `0x08110a24` | `0x085581b8` | `0x08137d20` |
| `__NFUN_123__` | `UObject::execNotEqual_StringString` (`!=`, string) | 123 / `0x7b` | `…/Object/NotEqual_StrStr.uc:10` | `0x081108d3` / `0x081108df` | `0x08558220` | `0x0813ed20` |
| `__NFUN_124__` | `UObject::execComplementEqual_StringString` (`~=`, string) | 124 / `0x7c` | `…/Object/ComplementEqual_StrStr.uc:10` | `0x081108ec` / `0x081108f8` | `0x08558218` | `0x0813ee90` |
| `__NFUN_129__` | `UObject::execNot_PreBool` (`!`) | 129 / `0x81` | `…/Object/Not_PreBool.uc:10` | `0x0810fa78` / `0x0810fa84` | `0x08558678` | `0x0812fd10` |
| `__NFUN_130__` | `UObject::execAndAnd_BoolBool` (`&&`) | 130 / `0x82` | `…/Object/AndAnd_BoolBool.uc:10` | `0x0810fac3` / `0x0810facf` | `0x08558660` | `0x0812ffc0` |
| `__NFUN_132__` | `UObject::execOrOr_BoolBool` (`||`) | 132 / `0x84` | `…/Object/OrOr_BoolBool.uc:10` | `0x0810faf5` / `0x0810fb01` | `0x08558650` | `0x081301b0` |
| `__NFUN_150__` | `UObject::execLess_IntInt` (`<`) | 150 / `0x96` | `…/Object/Less_IntInt.uc:10` | `0x0810fcb7` / `0x0810fcc3` | `0x085585c0` | `0x081312b0` |
| `__NFUN_153__` | `UObject::execGreaterEqual_IntInt` (`>=`) | 153 / `0x99` | `…/Object/GreaterEqual_IntInt.uc:10` | `0x0810fd02` / `0x0810fd0e` | `0x085585a8` | `0x081315b0` |
| `__NFUN_154__` | `UObject::execEqualEqual_IntInt` (`==`, int) | 154 / `0x9a` | `…/Object/EqualEqual_IntInt.uc:10` | `0x0810fd1b` / `0x0810fd27` | `0x085585a0` | `0x081316b0` |
| `__NFUN_279__` | `AActor::execDestroy` (`Actor.Destroy`) | 279 / `0x117` | `…/Actor/Destroy.uc:10` | `0x081117a6` / `0x081117b2` | `0x0855aac4` | `0x0827a0e0` |
| `__NFUN_281__` | `UObject::execIsInState` (`IsInState`) | 281 / `0x119` | `…/Object/IsInState.uc:10` | `0x08110d51` / `0x08110d5d` | `0x085580b0` | `0x08136220` |
| `__NFUN_313__` | `AActor::execDynamicActors` (`DynamicActors` iterator) | 313 / `0x139` | `…/Actor/DynamicActors.uc:10` | `0x081115e4` / `0x081115f0` | `0x0855ab54` | `0x0827ad70` |
| `__NFUN_530__` | `AController::execRemoveController` (`RemoveController`) | 530 / `0x212` | `…/Controller/RemoveController.uc:10` | `0x08112426` / `0x08112432` | `0x0855a6c4` | `0x081badd0` |

**Suffix proof, bounded:** for these 14 tokens, `N` in `__NFUN_N__` equals the declared native index and the `GNatives` immediate index. This is proven by the two-record agreement above. It is **not** a claim that every `__NFUN_*` suffix is a native index or that the decompiler has authoritative global metadata.

---

## 4. Occurrence inventory summary

| Source file | Scope unit | In-scope token counts | Total |
|---|---|---|---:|
| `Controller/Destroyed.uc` | `Controller.Destroyed` | 119×3, 129×1, 130×2, 150×1, 279×1, 530×1 | 9 |
| `Actor/LostChild.uc` | `Actor.LostChild` | none (native dispatch only) | 0 |
| `Actor/Destroy.uc` | `Actor.Destroy` | none (native body only) | 0 |
| `DudePlayer/TravelPostAccept.uc` | `DudePlayer.TravelPostAccept` | 114×2, 119×2, 129×1, 130×1, 132×2, 153×1, 154×1 | 10 |
| `P2Player/TravelPostAccept.uc` | `P2Player.TravelPostAccept` | 114×2, 119×4, 129×1, 130×1, 132×1, 150×1, 281×1 | 11 |
| `P2GameInfoSingle/PostTravel.uc` | `P2GameInfoSingle.PostTravel` | 114×1, 119×5, 123×1, 129×3, 130×4, 132×2, 150×6, 153×1, 154×1, 279×1 | 25 |
| `GameState/PostLevelChange.uc` | `GameState.PostLevelChange` | 119×14, 124×6, 129×3, 130×1, 150×9, 153×2, 279×3, 313×6 | 44 |
| `GameState/PreLevelChange.uc` | `GameState.PreLevelChange` | 114×4, 119×6, 123×1, 124×5, 129×2, 130×3, 150×7, 154×4, 281×1, 313×6 | 39 |
| `P2GameInfoSingle/CheckForErrandCompletion.uc` | `CheckForErrandCompletion` | 114×2, 123×2, 129×1, 130×1 | 6 |
| `P2GameInfoSingle/WillPlayerBeDivertedHome.uc` | `WillPlayerBeDivertedHome` | 129×3, 130×4 | 7 |
| `GameInfo/ProcessServerTravel.uc` | `GameInfo.ProcessServerTravel` | 119×3, 130×2, 154×1, 313×1 | 7 |
| **Total** | | | **158** |

The detailed row-level inventory, including line numbers and expressions, is `02_PLACEHOLDER_OCCURRENCE_INVENTORY.csv` (60 rows; two zero-occurrence native-only rows for `GUR-022` and `GUR-025`).

---

## 5. Target outcomes

### 5.1 Target decision table

| GUR | Status | Decision | Token scope | Boundary |
|---|---|---|---|---|
| `GUR-019` | `CONFIRMED_NATIVE_MAPPING` | Resolved `__NFUN_530__` and controller sequence | 150; 279; 530 | `RemoveController` body not traced |
| `GUR-022` | `CONFIRMED_NATIVE_MAPPING` | Resolved LostChild out-param and receiver | none direct | handler body not in scope |
| `GUR-025` | `PARTIALLY_RESOLVED` | Corrected premise; decoded Projectors cleanup | none direct | `+0xd0/+0xd4` field identity `NOT_VERIFIABLE` |
| `GUR-029` | `CONFIRMED_NATIVE_MAPPING` | Reconstructed first-level predicate | 114; 129; 130; 132 | no branch reachability claim |
| `GUR-036` | `CONFIRMED_NATIVE_MAPPING` | Resolved seven named helper tokens | 130; 114; 119; 129; 154; 279; 281 | enumerated tokens only |
| `GUR-056` | `CONFIRMED_NATIVE_MAPPING` | Resolved `__NFUN_129__` negation polarity | 129 | no runtime branch claim |
| `GUR-057` | `CONFIRMED_NATIVE_MAPPING` | Reconstructed line 16 compound predicate | 114; 119; 129; 130; 132; 153; 154 | no runtime branch claim |
| `GUR-061` | `PARTIALLY_RESOLVED` | Bounded pending-level ctor/layout trace | none direct | native inventory transfer `NOT_VERIFIABLE` |
| `GUR-062` | `PARTIALLY_RESOLVED` | Resolved guard semantics; name not verifiable | none direct | exact local name `NOT_VERIFIABLE` |
| `GUR-066` | `PARTIALLY_RESOLVED` | Bounded 14-token family map | all 14 | general token space not inventoried |
| `GUR-086` | `PARTIALLY_RESOLVED` | Bounded 14-token family map | all 14 | global map remains open |

### 5.2 `GUR-019` — `Controller.Destroyed` line 17 helper

`__NFUN_530__` is `AController::execRemoveController`. The declaration is `native(530)`; `GNatives` registers index `530` (`0x212`) at `0x08112426`, calling `GRegisterNative` at `0x08112432` with slot `0x0855a6c4`, whose value is `0x081badd0` (`AController::execRemoveController`).

The surrounding script is consistent: line 12 `__NFUN_150__` is `Less_IntInt`, so the authority guard is `Role < ROLE_Authority`; line 31 `__NFUN_279__` is `AActor::execDestroy`, i.e. `PRI.Destroy()`. `Controller.RemoveController` is therefore the line-17 cleanup call, not a guessed helper.

### 5.3 `GUR-022` — LostChild dispatch out-parameter

`ULevel::DestroyActor` window `0x081f0e55–0x081f0e8e`:

- `0x081f0e55`: `[esp+0x34] = ebx` — the out-parameter slot receives the destroyed `Actor`.
- `esi` was loaded at `0x081f0cb5` from `[ebx+0x74]` — the receiver is `Actor->Owner`.
- `0x081f0e5e`: load FName global `0x086373d0`; `0x081f0e72`: `UObject::FindFunctionChecked`.
- `0x081f0e8e`: `ProcessEvent` through `[vtable+0x14]` with the out-parameter pointer.

The FName global is `LostChild`: `0x08460c1a` is the UTF-16 literal `LostChild`; `0x081c4436` constructs it and `0x081c444f` stores the result to `0x086373d0`. The out-param identity is therefore the **destroyed Actor itself**, and the receiver is its **Owner**. The handler body and runtime effect remain out of scope.

### 5.4 `GUR-025` — `AActor::Destroy` loop correction

`AActor::Destroy` is at `0x0818c2b0`. The loop at `0x0818c304–0x0818c390` walks a `TArrayNoInit<FProjectorRenderInfo*>` at `AActor+0x13c/+0x140`:

- count at `[edi+0x140]`; data pointer at `[edi+0x13c]`;
- for each element, decrement the refcount at `[obj]`;
- when the refcount reaches zero, free the element through the GMalloc vtable at `[ecx+0x8]` (`0x0818c338`);
- then call `FArray::Remove` at `0x08145700` (`0x0818c2ff`).

This is the **Projectors** cleanup loop. There is **no access to `Touching` at `+0xbc`** anywhere in the body. The call at `0x0818c3bb` is a GMalloc free of `[Actor+0xd4]`, not a second loop. It is followed by a GMalloc free of `[Actor+0xd0]` at `0x0818c3e7`, zeroing both fields, `KTermActorKarma` at `0x08313c50`, and `UObject::Destroy` at `0x081512f0`.

The WP02 UR-10 label “touching-reference cleanup loop” is therefore corrected: the decoded loop is Projectors cleanup. The exact identities of the fields at `+0xd0/+0xd4` remain `NOT_VERIFIABLE`: DWARF declares `INT LightingTag`/`ActorTag` at offsets 208/212, while the code frees them as pointers.

### 5.5 `GUR-029` and `GUR-057` — DudePlayer line 16 predicate

`DudePlayer.TravelPostAccept` line 16 reconstructs exactly as:

```text
checkg == None
|| checkg.TheGameState == None
|| (checkg.TheGameState.bFirstLevelOfDay && !checkg.bLoadedSavedGame)
```

The two nested `__NFUN_132__` calls are left-associative `||`; `__NFUN_114__` is object `==`; `__NFUN_130__` is `&&`; `__NFUN_129__` is `!`. The inner first-level term is exactly `bFirstLevelOfDay && !bLoadedSavedGame`, but the **full branch also contains the two outer null guards**. This resolves the WP03 UR-01 / WP04 UR-WP04-02 predicate question without claiming runtime branch reachability.

`P2Player.TravelPostAccept` line 37 is a different, simpler guard:

```text
P2GameInfoSingle(Level.Game) == None
|| !P2GameInfoSingle(Level.Game).bLoadedSavedGame
```

The two variants must not be conflated.

### 5.6 `GUR-036` — seven-token mapping

The seven tokens named by the issue are resolved: `130` = `&&`, `114` = object `==`, `119` = object `!=`, `129` = `!`, `154` = int `==`, `279` = `Actor.Destroy`, `281` = `IsInState`. Occurrences in `PreLevelChange`, `PostLevelChange`, `DudePlayer`, `P2Player`, `PostTravel`, and `ProcessServerTravel` decode consistently. `313` = `DynamicActors` is also confirmed for the adjacent `foreach` family. This is a token-identity result; it does not assert branch reachability or runtime order.

### 5.7 `GUR-056` — `__NFUN_129__` polarity

`__NFUN_129__` is `UObject::execNot_PreBool`, i.e. boolean negation. `CheckForErrandCompletion.uc:35` is `if(!IsWeekend())`. `WillPlayerBeDivertedHome.uc:13` uses `129`/`130` inside a conjunction. The polarity is negation, not identity. The variant `IsWeekend` bodies were not runtime-evaluated.

### 5.8 `GUR-061` — pending-level construction and inventory boundary

Bounded native evidence:

- `UPendingLevel::UPendingLevel(UEngine*, FURL const&)` at `0x0830bf90` calls `ULevelBase` ctor `0x081f7330`; vtable `0x0849c1e8`; fields `+0x8c Success`, `+0x90 SentJoin`, `+0x94 LonePlayer`, `+0x98 FilesNeeded`, `+0x9c Error` (`FString`); class size `0xa8` (168).
- `UNetPendingLevel::InternalConstructor(void*)` at `0x0830df30` initializes the `UObject` base, vtable `0x08482888`, secondary vtable `0x08482900`, an array at `+0x2c` (`FArray::Realloc(4)`), a self-pointer at `+0x38`, a `FURL` at `+0x44`, and zeroes `+0x9c/+0xa0/+0xa4`.
- The only direct call to the `UPendingLevel` base ctor found is `0x08302f2c` inside `UDemoPlayPendingLevel::UDemoPlayPendingLevel` at `0x08302f10`.
- `UGameEngine::LoadMap` receives a `UPendingLevel*` parameter; no direct `UNetPendingLevel::InternalConstructor` call was found, consistent with class-factory invocation.

**Boundary:** the general construction caller/factory path and the population writers were not fully traced. The native inventory-transfer path carrying `TravelInv`/`GameState` across the level boundary is `NOT_VERIFIABLE` within the authorized bounded static analysis. Script carriers in `PostTravel.uc` are adjacent context, not proof of native transfer.

### 5.9 `GUR-062` — LoadMap PostLoadGame guard

`UGameEngine::LoadMap` guard `[ebp-0x48bc]`:

- load at `0x081dca8d`; test at `0x081dca9e`;
- zero skips the sweep to `0x081dcbc4`;
- nonzero iterates `GLevel` (`[Engine+0x110]`) actors via `[Level+0x2c]/[Level+0x30]`, calls `FindFunctionChecked` with FName global `0x086371b4` (`ENGINE_PostLoadGame`), and dispatches `ProcessEvent` at `0x081dcaf6`;
- guard is set `0` at `0x081dc717`;
- guard is set `1` at `0x081dcf3a` on the path at `0x081dcf20`, gated by `test BYTE PTR [eax+0x36c],0x4` at `0x081db676`.

**Semantics:** the guard is a nonzero post-load dispatch flag that enables the all-actor `PostLoadGame` sweep. **The exact DWARF local name is `NOT_VERIFIABLE`**: `bLoadedSavedGame` and `MapParent` alias the same `fbreg -18628` slot in overlapping ranges at the dispatch PC. The guard must be referred to by stack slot, not by an asserted variable name.

### 5.10 `GUR-066` and `GUR-086` — bounded family vs global map

The 14-token family is proven by declaration + registration agreement, and all bounded occurrences decode consistently. That resolves the helper-identity question **for the target family**. It does not produce a general `__NFUN_*` map: the remaining token space was not inventoried, and no suffix-only rule is asserted. `GUR-086` remains open beyond the 14-token boundary.

---

## 6. Corrected premises and rejected shortcuts

| Item | Correction |
|---|---|
| `__NFUN_132__` | It is `||` (`OrOr_BoolBool`), not equality or `&&`. The two nested calls in DudePlayer line 16 are left-associative `||`. |
| `GUR-022` out-param | The out-param is the destroyed `Actor`; the receiver is `Actor->Owner`. |
| `GUR-025` “Touching” loop | The loop is `Projectors` cleanup at `AActor+0x13c/+0x140`; no `+0xbc` access. `0x0818c3bb` is a heap free, not a second loop. |
| `GUR-062` guard name | `bLoadedSavedGame` and `MapParent` alias the same DWARF slot; only the stack-slot semantics are proven. |
| `GUR-061` construction | Only the demo pending-level base-ctor call was found directly; a general construction site was not established. |
| `GUR-056` polarity | `129` is `!`; the IsWeekend use is negated. |

Rejected shortcuts include: suffix-only inference outside the proven family, numeric-similarity token merging, name/string-only mapping, treating `0x0818c3bb` as a loop, asserting a LoadMap guard name, claiming native inventory transfer from script carriers, and asserting runtime order/success from static evidence. These are recorded in `07_REJECTIONS_AND_DEPENDENCIES.csv`.

---

## 7. Unresolved boundaries

| Boundary | Target(s) | Status | Reason |
|---|---|---|---|
| Exact identity of `AActor+0xd0/+0xd4` fields | `GUR-025` | `NOT_VERIFIABLE` | DWARF says `INT LightingTag`/`ActorTag`; code frees them as pointers |
| Native inventory transfer path | `GUR-061` | `NOT_VERIFIABLE` | Bounded windows do not trace the native serialization/transfer body |
| Exact LoadMap guard local name | `GUR-062` | `NOT_VERIFIABLE` | `bLoadedSavedGame`/`MapParent` alias `fbreg -18628` |
| General `__NFUN_*` map | `GUR-066`, `GUR-086` | `BOUNDED` | Only the 14-token family was inventoried; 10,847 files remain outside scope |
| Runtime order/success | all | `NOT_ASSERTED` | No game execution, `.usa`, or network test was authorized or performed |

These are irreducible within this workstream’s authorization. Resolving them would require separate authorization for deeper dataflow, runtime observation, or a fresh extraction mode.

---

## 8. Phase and WP impact

PCE-WS-02 is **evidence-only**. It does not change any Phase 3 status and does not close any GUR by itself.

- **WP01–WP03:** remain `CLOSED_WITH_UNRESOLVED_EVIDENCE`.
- **WP04:** remains `PARTIAL`.
- **Phase 3 closure:** `P3-AC-2026-12-10` unchanged; Phase 3 remains administratively closed.
- **89-entry register:** unchanged at 89 rows.
- **PCE-01 and PCE-WS-01:** unchanged; PCE-WS-01 independent acceptance remains `PASS`.

The mapping may support a future closure review by supplying proven token identities and explicit boundaries. It does not authorize a register edit or a status change.

---

## 9. Validation and integrity

- **Exactly 11 files** are present in the output root: this report, `01`–`09` CSVs, and `MANIFEST.sha256`.
- **Manifest:** covers the first 10 files, excludes itself; **10/10** hashes verify.
- **Validation ledger:** `09_VALIDATION_RECORDS.csv`, **57/57 PASS**, no `FAIL`.
- **Protected baselines:** **4/4 MATCH**:
  - database `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`
  - ELF `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`
  - Parser V2.1 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`
  - WP03 disassembly `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151`
- **PCE-WS-01 integrity:** its manifest verifies **9/9** and its 10 deliverables are unchanged.
- **Global register:** 89 rows, unchanged.

No prohibited operation was performed. No new artifact was created outside the PCE-WS-02 output root; scratch disassembly windows remain in the approved `/tmp/opencode` area.

---

## 10. Final 14-item response

1. **Completion status:** `MAPPING_COMPLETE_WITH_UNRESOLVED_HELPERS`.
2. **Target IDs:** `GUR-019`, `GUR-022`, `GUR-025`, `GUR-029`, `GUR-036`, `GUR-056`, `GUR-057`, `GUR-061`, `GUR-062`, `GUR-066`, `GUR-086`.
3. **Target count:** 11.
4. **Token count:** 14.
5. **Occurrence total:** 158.
6. **Helper decision counts:** 14 `CONFIRMED_NATIVE_MAPPING`; 0 unresolved token identities within the 14-token family.
7. **Target decision counts:** 6 `CONFIRMED_NATIVE_MAPPING`; 5 `PARTIALLY_RESOLVED`; 0 `BLOCKED`.
8. **Native-index count:** 14 tokens with directly registered native indices.
9. **Suffix proof:** within the 14-token family, `__NFUN_N__` suffix = declared `native(N)` = `GNatives` immediate `N`; no global suffix rule is claimed.
10. **WP impact:** evidence-only; WP01–WP03 `CLOSED_WITH_UNRESOLVED_EVIDENCE`, WP04 `PARTIAL`, Phase 3 closure unchanged; no status/register edit.
11. **Validation:** 57/57 checks `PASS`.
12. **Manifest:** 10/10 files verify; manifest excludes itself; exactly 11 files total.
13. **Baselines:** 4/4 protected hashes `MATCH`; 89-entry register unchanged; PCE-WS-01 manifest 9/9.
14. **New FAILs / extra authorization:** 0 new `FAIL`s; no extra authorization was used or is claimed. Runtime, `.usa`, network, fresh UELib extraction, full CFG, or a global token inventory would require separate authorization.

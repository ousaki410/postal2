# comparison.md — .u packages in POSTAL 2 (Linux) vs. v1407 reference sets

*All operations are file‑only; no .u files were modified; no external tools installed.*

---

## 1.  Game .u files (two System directories)

### `./game/POSTAL 2/System/` — 41 files

| # | .u file | bytes |
|---|---------|-------|
| 1 | AIPack.u | 1,456,263 |
| 2 | AWEffects.u | 75,962 |
| 3 | AWGame.u | 574 |
| 4 | AWInventory.u | 287,635 |
| 5 | AWPStuff.u | 280,298 |
| 6 | AWPStuffToo.u | 31,197 |
| 7 | AWPawns.u | 704,040 |
| 8 | AWShell.u | 35,064 |
| 9 | AWWrapGame.u | 580 |
| 10 | BaseFX.u | 142,462 |
| 11 | BasePeople.u | 1,811,570 |
| 12 | Core.u | 69,714 |
| 13 | EDStuff.u | 252,383 |
| 14 | Editor.u | 587,355 |
| 15 | Engine.u | 5,101,132 |
| 16 | FPSGame.u | 529,759 |
| 17 | FX.u | 681,843 |
| 18 | FX2.u | 40,241 |
| 19 | Fire.u | 15,763 |
| 20 | GameTypes.u | 690,562 |
| 21 | Inventory.u | 1,122,893 |
| 22 | IpDrv.u | 55,069 |
| 23 | MoreGame.u | 406,805 |
| 24 | MultiBase.u | 563,552 |
| 25 | MultiGame.u | 251,908 |
| 26 | MultiStuff.u | 85,069 |
| 27 | P2R.u | 34,328 |
| 28 | People.u | 284,760 |
| 29 | Postal2Extras.u | 270,287 |
| 30 | Postal2Game.u | 3,912,023 |
| 31 | Postal2Holidays.u | 427,648 |
| 32 | PostalArcade.u | 152,806 |
| 33 | ReopeningJune2016Scr.u | 6,895 |
| 34 | Shell.u | 1,459,278 |
| 35 | UBrowser.u | 365,305 |
| 36 | UDebugMenu.u | 228,134 |
| 37 | UTBrowser.u | 224,417 |
| 38 | UTServerAdmin.u | 122,193 |
| 39 | UWeb.u | 32,042 |
| 40 | UWindow.u | 727,252 |
| 41 | UnrealEd.u | 8,407 |

### `./game/POSTAL 2/Paradise Lost/System/` — 9 files

| # | .u file | bytes |
|---|---------|-------|
| 1 | (name_conflict)_PLGame.u | 328,643 |
| 2 | PLBase.u | 44,158 |
| 3 | PLFX.u | 177,214 |
| 4 | PLGame.u | 452,851 |
| 5 | PLInventory.u | 301,864 |
| 6 | PLPawns.u | 1,580,871 |
| 7 | PLShell.u | 175,926 |
| 8 | RevSkr01.u | 23,673 |
| 9 | RevSkr02.u | 17,528 |

**Proof of existence for RevSkr01 / RevSkr02:**

```bash
$ ls -la "./game/POSTAL 2/Paradise Lost/System/RevSkr01.u" "./game/POSTAL 2/Paradise Lost/System/RevSkr02.u"
-rw------- 1 wxm wxm 23673 2023-12-26 ./game/POSTAL 2/Paradise Lost/System/RevSkr01.u
-rw------- 1 wxm wxm 17528 2023-12-26 ./game/POSTAL 2/Paradise Lost/System/RevSkr02.u
```

**Total unique package stems (dropping .u): 50**

---

## 2.  Reference sets top‑level package directories

### `ls -1 ./ref/v1407-stp` (27 dirs, `.git` & `README.md` excluded)

```
AIPack
BaseFX
BasePeople
Core
Editor
Engine
Fire
FPSGame
FX
GameTypes
Inventory
IpDrv
MoreGame
MultiBase
MultiGame
MultiStuff
People
Postal2Game
Setup
Shell
UBrowser
UDebugMenu
UnrealEd
UTBrowser
UTServerAdmin
UWeb
UWindow
```

### `ls -1 ./ref/v1407-kizoky` (42 dirs, `.git` & `README.md` excluded)

```
AIPack
AWEffects
AWGame
AWInventory
AWPawns
AWPStuff
AWPStuffToo
AWShell
AWWrapGame
BaseFX
BasePeople
Core
Editor
EDStuff
Engine
Fire
FPSGame
FX
FX2
GameTypes
Inventory
MoreGame
MultiBase
MultiGame
MultiStuff
P2R
People
Postal2Extras
Postal2Game
Postal2Holidays
PostalArcade
ReopeningJune2016Scr
Setup
Shell
UBrowser
UDebugMenu
UnrealEd
UTBrowser
UTServerAdmin
UWeb
UWindow
WorkshopSample
```

---

## 3.  `.uc` source‑file counts per package (measured **in the reference sets**)

### 3.1  Game packages (50 stems from section 1)

| Package (stem) | .uc in v1407‑stp | .uc in v1407‑kizoky |
|----------------|------------------|---------------------|
| (name_conflict)_PLGame | 0 | 0 |
| PLBase | 0 | 0 |
| PLFX | 0 | 0 |
| PLGame | 0 | 0 |
| PLInventory | 0 | 0 |
| PLPawns | 0 | 0 |
| PLShell | 0 | 0 |
| RevSkr01 | 0 | 0 |
| RevSkr02 | 0 | 0 |
| AWGame | 0 | 1 |
| AWWrapGame | 0 | 1 |
| ReopeningJune2016Scr | 0 | 4 |
| AWShell | 0 | 8 |
| P2R | 0 | 10 |
| AWPStuffToo | 0 | 15 |
| Postal2Extras | 0 | 16 |
| PostalArcade | 0 | 21 |
| AWInventory | 0 | 31 |
| FX2 | 0 | 36 |
| EDStuff | 0 | 47 |
| Postal2Holidays | 0 | 50 |
| AWEffects | 0 | 53 |
| AWPStuff | 0 | 71 |
| AWPawns | 0 | 72 |
| UTServerAdmin | 4 | 4 |
| IpDrv | 7 | 0 |
| Core | 7 | 7 |
| Fire | 7 | 7 |
| UWeb | 7 | 7 |
| UnrealEd | 7 | 7 |
| GameTypes | 9 | 57 |
| UDebugMenu | 12 | 12 |
| Editor | 16 | 16 |
| People | 26 | 34 |
| MultiStuff | 34 | 36 |
| MoreGame | 34 | 66 |
| AIPack | 39 | 44 |
| BasePeople | 48 | 89 |
| BaseFX | 49 | 77 |
| MultiBase | 51 | 53 |
| MultiGame | 57 | 61 |
| UBrowser | 63 | 63 |
| UTBrowser | 64 | 64 |
| Shell | 77 | 158 |
| UWindow | 80 | 81 |
| Postal2Game | 105 | 136 |
| FPSGame | 106 | 130 |
| FX | 184 | 193 |
| Engine | 198 | 208 |
| Inventory | 212 | 257 |

**Sums over the 50 game packages only**  
- v1407‑stp: **1,503**  
- v1407‑kizoky: **2,303**

---

### 3.2  Ref‑only packages (exist in the reference roots but **not** as `.u` files in the game)

| Package (stem) | .uc in v1407‑stp | .uc in v1407‑kizoky |
|----------------|------------------|---------------------|
| Setup | 5 | 5 |
| WorkshopSample | 0 | 16 |

**Grand totals (50 game + 2 ref‑only)**  
- v1407‑stp: 1,503 + 5 = **1,508** ✅  
- v1407‑kizoky: 2,303 + 21 = **2,324** ✅

*Matches `find ./ref/v1407-stp -name '*.uc' | wc -l` = 1508 and `find ./ref/v1407-kizoky -name '*.uc' | wc -l` = 2324.*

---

## 4.  Four‑way category comparison (directory presence)

| Category | Definition | Packages (stem) | Count |
|----------|------------|-----------------|-------|
| **Only in the game** (no directory in either ref) | Stem exists in `./game/POSTAL 2/System/` or `./game/POSTAL 2/Paradise Lost/System/` but **no** top‑level directory in either ref root | `(name_conflict)_PLGame`, `PLBase`, `PLFX`, `PLGame`, `PLInventory`, `PLPawns`, `PLShell`, `RevSkr01`, `RevSkr02` | **9** |
| **Only in v1407‑stp** | Directory exists in `v1407‑stp` **and not** in `v1407‑kizoky` | `IpDrv` | **1** |
| **Only in v1407‑kizoky** | Directory exists in `v1407‑kizoky` **and not** in `v1407‑stp` | `AWEffects`, `AWGame`, `AWInventory`, `AWPStuff`, `AWPStuffToo`, `AWPawns`, `AWShell`, `AWWrapGame`, `EDStuff`, `FX2`, `P2R`, `Postal2Extras`, `Postal2Holidays`, `PostalArcade`, `ReopeningJune2016Scr` | **15** |
| **In both references** | Directory exists in **both** `v1407‑stp` **and** `v1407‑kizoky` | `AIPack`, `BaseFX`, `BasePeople`, `Core`, `Editor`, `Engine`, `FPSGame`, `FX`, `Fire`, `GameTypes`, `Inventory`, `MoreGame`, `MultiBase`, `MultiGame`, `MultiStuff`, `People`, `Postal2Game`, `Shell`, `UBrowser`, `UDebugMenu`, `UTBrowser`, `UTServerAdmin`, `UWeb`, `UWindow`, `UnrealEd` | **25** |

**Sum: 9 + 1 + 15 + 25 = 50** (all 50 game package stems accounted for)

---

## 5.  Notes

- `RevSkr01.u` / `RevSkr02.u` are real files in the Paradise Lost System directory (shown with `ls -la` above). They are part of the 9 `.u` files there.
- `(name_conflict)_PLGame.u` is a packaging artifact — the archive contained two different `PLGame.u` payloads, one was renamed during extraction.
- The `.uc` counts in sections 3.1 & 3.2 are per‑package, measured inside each reference set's `Classes/` subdirectory.
- Column totals now reconcile exactly with the global `find` counts (1508 / 2324).
- The directory lists in section 2 use the exact `ls -1` output with `.git` and `README.md` excluded.
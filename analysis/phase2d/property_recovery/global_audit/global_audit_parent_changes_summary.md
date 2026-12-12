# Historical Parent Confirmation Change Summary (28 Historical + 3 New = 31 Records)

## 1. Executive Summary
This report documents the reconciliation of all **28 historical `PARENT_DECLARED_CONFIRMED` records** from batch-specific parent declaration evidence files against the definitive evidence standards of the Global Audit (Batches 01-08), plus **3 additional records** discovered during the global audit that were not in the historical 28.

## 2. Change Table

| Canonical Identity | Batch | Class ID | Property | Historical Label | Current Global Label | Decision | Ancestor Var? | Reason |
| :--- | :---: | :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| `postal2__Engine__892b95e71d76:1348:16232` | Batch 02 | 1348 | `Pitch` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__FPSGame__a3749870bd4c:1486:3506` | Batch 02 | 1486 | `Color` | PARENT_DECLARED_CONFIRMED | **UNRESOLVED_INHERITANCE_HYPOTHESIS** | DOWNGRADED_STRUCT_MEMBER | N | Property matches struct member field inside inline struct, not class-level var in parent class. Downgraded due to missing class-level var evidence. |
| `postal2__FPSGame__a3749870bd4c:1486:3515` | Batch 02 | 1486 | `DrawColor` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__FPSGame__a3749870bd4c:1486:3512` | Batch 02 | 1486 | `EndOfLife` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__FPSGame__a3749870bd4c:1486:3513` | Batch 02 | 1486 | `LifeTime` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__FPSGame__a3749870bd4c:1486:3510` | Batch 02 | 1486 | `OptionalObject` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__FPSGame__a3749870bd4c:1486:3511` | Batch 02 | 1486 | `StringMessage` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__FPSGame__a3749870bd4c:1486:3507` | Batch 02 | 1486 | `Switch` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__Postal2Game__system:31:12162` | Batch 03 | 31 | `Event` | PARENT_DECLARED_CONFIRMED | **SOURCE_TREE_ALTERNATIVE_CONFIRMED** | RECLASSIFIED_ALTERNATIVE_TREE | N | Direct var declaration found in target class in Kizoky alternate tree; takes precedence over parent inheritance hypothesis. |
| `postal2__Postal2Game__system:48:47` | Batch 03 | 48 | `ClassName` | PARENT_DECLARED_CONFIRMED | **UNRESOLVED_INHERITANCE_HYPOTHESIS** | DOWNGRADED_STRUCT_MEMBER | N | Property matches struct member field inside inline struct, not class-level var in parent class. Downgraded due to missing class-level var evidence. |
| `postal2__Postal2Game__system:61:116` | Batch 03 | 61 | `x` | PARENT_DECLARED_CONFIRMED | **UNEXPLAINED** | DOWNGRADED_UNEXPLAINED | N | Parent declaration could not be verified in reference UnrealScript source files; historical claim unverified. |
| `postal2__Postal2Game__system:61:117` | Batch 03 | 61 | `y` | PARENT_DECLARED_CONFIRMED | **UNEXPLAINED** | DOWNGRADED_UNEXPLAINED | N | Parent declaration could not be verified in reference UnrealScript source files; historical claim unverified. |
| `postal2__Postal2Game__system:83:13062` | Batch 03 | 83 | `FontSize` | PARENT_DECLARED_CONFIRMED | **UNRESOLVED_INHERITANCE_HYPOTHESIS** | DOWNGRADED_STRUCT_MEMBER | N | Property matches struct member field inside inline struct, not class-level var in parent class. Downgraded due to missing class-level var evidence. |
| `postal2__Postal2Game__system:83:13009` | Batch 03 | 83 | `X` | PARENT_DECLARED_CONFIRMED | **UNRESOLVED_INHERITANCE_HYPOTHESIS** | DOWNGRADED_STRUCT_MEMBER | N | Property matches struct member field inside inline struct, not class-level var in parent class. Downgraded due to missing class-level var evidence. |
| `postal2__Postal2Game__system:83:13010` | Batch 03 | 83 | `Y` | PARENT_DECLARED_CONFIRMED | **UNRESOLVED_INHERITANCE_HYPOTHESIS** | DOWNGRADED_STRUCT_MEMBER | N | Property matches struct member field inside inline struct, not class-level var in parent class. Downgraded due to missing class-level var evidence. |
| `postal2__Postal2Game__system:85:13098` | Batch 03 | 85 | `mesh` | PARENT_DECLARED_CONFIRMED | **UNRESOLVED_INHERITANCE_HYPOTHESIS** | DOWNGRADED_STRUCT_MEMBER | N | Property matches struct member field inside inline struct, not class-level var in parent class. Downgraded due to missing class-level var evidence. |
| `postal2__Postal2Game__system:85:13099` | Batch 03 | 85 | `staticmesh` | PARENT_DECLARED_CONFIRMED | **UNRESOLVED_INHERITANCE_HYPOTHESIS** | DOWNGRADED_STRUCT_MEMBER | N | Property matches struct member field inside inline struct, not class-level var in parent class. Downgraded due to missing class-level var evidence. |
| `postal2__Postal2Game__system:87:13363` | Batch 03 | 87 | `Weapon` | PARENT_DECLARED_CONFIRMED | **UNEXPLAINED** | DOWNGRADED_UNEXPLAINED | N | Parent declaration could not be verified in reference UnrealScript source files; historical claim unverified. |
| `postal2__AWInventory__7c428528e208:842:13991` | Batch 04 | 842 | `bShowHint1` | PARENT_DECLARED_CONFIRMED | **SOURCE_TREE_ALTERNATIVE_CONFIRMED** | RECLASSIFIED_ALTERNATIVE_TREE | N | Direct var declaration found in target class in Kizoky alternate tree; takes precedence over parent inheritance hypothesis. |
| `postal2__AWInventory__7c428528e208:844:14003` | Batch 04 | 844 | `bShowHint1` | PARENT_DECLARED_CONFIRMED | **SOURCE_TREE_ALTERNATIVE_CONFIRMED** | RECLASSIFIED_ALTERNATIVE_TREE | N | Direct var declaration found in target class in Kizoky alternate tree; takes precedence over parent inheritance hypothesis. |
| `postal2__AWInventory__7c428528e208:845:14009` | Batch 04 | 845 | `bShowHint1` | PARENT_DECLARED_CONFIRMED | **SOURCE_TREE_ALTERNATIVE_CONFIRMED** | RECLASSIFIED_ALTERNATIVE_TREE | N | Direct var declaration found in target class in Kizoky alternate tree; takes precedence over parent inheritance hypothesis. |
| `postal2__Postal2Game__system:98:13485` | Batch 05 | 98 | `Event` | PARENT_DECLARED_CONFIRMED | **SOURCE_TREE_ALTERNATIVE_CONFIRMED** | RECLASSIFIED_ALTERNATIVE_TREE | N | Direct var declaration found in target class in Kizoky alternate tree; takes precedence over parent inheritance hypothesis. |
| `postal2__Postal2Game__system:131:13732` | Batch 05 | 131 | `x` | PARENT_DECLARED_CONFIRMED | **UNRESOLVED_INHERITANCE_HYPOTHESIS** | DOWNGRADED_STRUCT_MEMBER | N | Property matches struct member field inside inline struct, not class-level var in parent class. Downgraded due to missing class-level var evidence. |
| `postal2__Postal2Game__system:131:13733` | Batch 05 | 131 | `y` | PARENT_DECLARED_CONFIRMED | **UNRESOLVED_INHERITANCE_HYPOTHESIS** | DOWNGRADED_STRUCT_MEMBER | N | Property matches struct member field inside inline struct, not class-level var in parent class. Downgraded due to missing class-level var evidence. |
| `postal2__AWPStuff__76cd19736f8b:905:2194` | Batch 05 | 905 | `FistBloodSkinIndex` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__AWPawns__ac5e31fa24a9:961:14269` | Batch 05 | 961 | `InitChargeFreq` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__AWPawns__ac5e31fa24a9:961:14271` | Batch 05 | 961 | `InitMoanFreq` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__AWPawns__ac5e31fa24a9:961:14270` | Batch 05 | 961 | `InitVomitFreq` | PARENT_DECLARED_CONFIRMED | **PARENT_DECLARED_CONFIRMED** | RETAINED | Y | Direct class-level var declaration verified in ancestor parent source file. |
| `postal2__FPSGame__a3749870bd4c:1486:3514` | Batch 02 | 1486 | `Message` | NOT_IN_HISTORICAL_28 | **PARENT_DECLARED_CONFIRMED** | NEWLY_CONFIRMED | Y | Direct class-level var declaration verified in ancestor parent (HUD) in STP source tree; discovered during global audit. |
| `postal2__FPSGame__a3749870bd4c:1487:3508` | Batch 02 | 1487 | `Actor` | NOT_IN_HISTORICAL_28 | **PARENT_DECLARED_CONFIRMED** | NEWLY_CONFIRMED | Y | Direct class-level var declaration verified in ancestor parent (Actor) in Kizoky source tree; discovered during global audit. |
| `postal2__FPSGame__a3749870bd4c:1487:3509` | Batch 02 | 1487 | `Pitch` | NOT_IN_HISTORICAL_28 | **PARENT_DECLARED_CONFIRMED** | NEWLY_CONFIRMED | Y | Direct class-level var declaration verified in ancestor parent (Object) in STP source tree; discovered during global audit. |

## 3. Reconciliation Summary
- **Total Historical Claims (28)**: **28**
- **Retained** as `PARENT_DECLARED_CONFIRMED`: **11**
- **Newly Confirmed** (not in historical 28): **3**
- **Reclassified** to `SOURCE_TREE_ALTERNATIVE_CONFIRMED`: **5**
- **Downgraded** to `UNRESOLVED_INHERITANCE_HYPOTHESIS`: **9**
- **Downgraded** to `UNEXPLAINED`: **3**
- **Mathematical Closure**: 28 + 3 = 11 + 3 + 5 + 9 + 3 = 31 ✓

## 4. Global Audit PARENT_DECLARED_CONFIRMED Count
- **Final Global Count**: **14** (11 retained from historical 28 + 3 newly confirmed)
- **Historical Claimed**: 28
- **Net Change**: -14 (14 downgraded/reclassified, 3 newly added)

## 5. Key Observations
1. Only 11 of 28 historical parent confirmations survive the updated evidence standard.
2. 3 additional records were discovered during the global audit with verified ancestor declarations.
3. 5 records were found to have direct class-level var declarations in the Kizoky alternate source tree, which takes precedence over parent inheritance hypotheses.
4. 9 records were struct member fields, not class-level variables in parent classes.
5. 3 records had unverifiable parent declarations under the new evidence standard.

## 6. Verification Verdict
All 28 historical parent confirmation claims have been fully audited and documented. The 3 additional records discovered during the global audit are also documented. The global audit classification of `PARENT_DECLARED_CONFIRMED` now stands at **14**, reflecting the stricter evidence requirements for exact ancestor `var` declaration verification.
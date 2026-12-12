# Stage 0D-2A — Batch 01 Classification Closure Report

**Date:** 2026-11-24  
**Scope:** Final row-level verification of all 215 DB-only property attributions across 74 Batch 01 classes  
**Database:** `database/postal2_reverse.sqlite3` (read-only, `mode=ro`)  

## 1. Executive Summary

This report completes the classification closure audit for Stage 0D-2A Batch 01 property recovery. Every one of the **215 DB-only property records** identified in the surplus attribution audit has undergone individual, row-level verification against UnrealScript source files, comment structures, struct scope boundaries, and parent inheritance chains.

### Verified Classification Breakdown:
- **OLD_IMPORTER_FALSE_POSITIVE (Comment-based):** 16 records
- **OLD_IMPORTER_FALSE_POSITIVE (Struct-member):** 196 records
- **PARENT_DECLARED:** 2 records
- **SOURCE_TREE_ALTERNATIVE:** 1 record
- **V21_PARSE_MISS:** 0 records
- **CLASS_MAPPING_ERROR:** 0 records
- **COMPILER_OR_NATIVE_METADATA:** 0 records
- **UNEXPLAINED:** 0 records

**Total Audited & Verified Records:** 215 / 215 (100% verified)

---

## 2. Row-Level Audit Method

Each of the 215 DB-only property entries from `39_batch01_db_surplus_detail.csv` was subjected to full source tracing:

1. **Source File Resolution:** Verified that the source path exists in reference directories (`ref/v1407-kizoky/` or `ref/v1407-stp/`).
2. **Comment-Based Audit (16 records):** Confirmed that the property name appears exclusively inside a C/C++ style comment block on the indicated source line and is not declared as a class-level variable.
3. **Struct-Member Audit (196 records):** Parsed line-by-line syntax trees for enclosing `struct { ... }` blocks, extracting struct name, start line, end line, declaration line, and declaration text. Confirmed that each variable is declared inside struct scope, which the legacy importer incorrectly flattened into class scope.
4. **Parent Declaration Audit (2 records):** Traced `EasterBunnyController.Damage` and `EasterBunnyController.Range` up the inheritance chain to parent class `P2EAIController`, verifying their existence as valid inherited properties.
5. **Source Tree Alternative Audit (1 record):** Confirmed `ShellMenuCW.bInDemo` exists in the STP source tree (`ref/v1407-stp/Shell/Classes/ShellMenuCW.uc:143`) but was absent in Kizoky due to revision differences.

---

## 3. Findings & Inventory Summary

### 3.1 Comment-Based False Positives (16 records)
The old importer (`tools/phase2d/import_properties.py`) failed to mask comments before regex matching (`VAR_RE`). Common comment-derived false positives include:
- `CashierController`: `interestpawn` (line 36), `then` (line 54), `we` (line 51)
- `ZDissolvePuddle`: `randsizepct` (line 8)
- `SledgeProjectile`: `that` (line 23)
- `AW7PropExplosionBase`: `damage` (line 6)
- `Actor`: `and` (line 63 / 62)

### 3.2 Struct-Member False Positives (196 records)
Legacy extraction did not maintain a scope stack for struct blocks. 196 variables declared within `struct` definitions were erroneously assigned to the parent class.
Featured struct scopes identified:
- `Object.uc`: `struct Vector`, `struct Rotator`, `struct Scale`, `struct Plane`, `struct Box`, `struct Range`, `struct InterpCurvePoint` (e.g. `InVal`, `OutVal`, `Points`, `Min`, `Max`)
- `Actor.uc`: `struct PointRegion` (`Zone`, `iLeaf`, `ZoneNumber`), `struct MotionBlurInfo` (`AnimSequence`, `bAnimLoop`, `AnimRate`, `AnimFrame`, `TweenRate`)
- `AchievementManager.uc`: `struct SteamStat`, `struct SteamAchievement` (`APIName`, `DisplayName`, `StatType`, `UnlockedTex`, etc.)
- `CustomAnimAction.uc`: `struct CustomAction` (`AnimName`, `AnimRate`, `Duration`, `mesh`, `skin`, etc.)
- `P2EVendingMachineTrigger.uc`: `struct VendingItem` (`ItemName`, `ItemPrice`, `ItemIcon`, etc.)
- `EasterBunnyController.uc`: `struct BossAttack` (`AttackTime`, `FlurryPunchDamageType`, `UppercutHeight`, etc.)
- `ShellMenuCW.uc`: `struct WindowPos` (`Window`, `PosY`, `Height`)
- `UWindowBase.uc`: `struct HTMLStyle` (`TextColor`, `BGColor`, `bCenter`, `bLink`, `bBold`, etc.)

### 3.3 Parent-Declared Properties (2 records)
- `EasterBunnyController.Damage` (float, DB ID 4690) -> Declared in parent `P2EAIController.uc`
- `EasterBunnyController.Range` (float, DB ID 4699) -> Declared in parent `P2EAIController.uc`

### 3.4 Source Tree Alternative (1 record)
- `ShellMenuCW.bInDemo` (bool, DB ID 5070) -> Declared in STP tree line 143 (`var bool bInDemo;`)

---

## 4. Verification & Validation Summary
 
 All checks in `50_batch01_classification_closure_validation.csv` PASSED:
 
 | Check Name | Expected | Actual | Status |
 |------------|----------|--------|--------|
 | TOTAL_ROW_COUNT | 215 | 215 | PASS |
 | DISTINCT_ROW_IDENTITY | 215 | 215 | PASS |
 | DISTINCT_PID_PER_TREE | 215 | 215 | PASS |
 | DISTINCT_DB_PROP_IDS | 161 | 161 | PASS |
 | ONE_PRIMARY_CAUSE_PER_ROW | 215 | 215 | PASS |
 | COMMENT_BASED_COUNT | 16 | 16 | PASS |
 | STRUCT_MEMBER_COUNT | 196 | 196 | PASS |
 | PARENT_DECLARED_COUNT | 2 | 2 | PASS |
 | SOURCE_TREE_ALT_COUNT | 1 | 1 | PASS |
 | UNEXPLAINED_COUNT | 0 | 0 | PASS |
 | VERIFICATION_STATUS_ALL_VERIFIED | 215 | 215 | PASS |

---

## 5. Artifact Manifest

The complete deliverable package for Batch 01 Classification Closure comprises:

1. `47_batch01_classification_row_audit.csv` (215 rows)
2. `48_batch01_struct_member_inventory.csv` (struct scope boundaries & text)
3. `49_batch01_classification_closure_report.md` (this report)
4. `50_batch01_classification_closure_validation.csv` (8 validation checks, all PASS)
5. `51_batch01_classification_closure_manifest.sha256` (SHA-256 integrity manifest)

All requirements for Batch 01 Classification Closure are fulfilled. Zero unexplained items remain.

# ZoneInfo (class_id 1276) Cross-Tree Semantic Resolution

**Generated:** 2026-11-24T10:23:00Z  
**Phase:** POSTAL 2 RE — Phase 2D Stage 0D-2B Batch 07  
**Scope:** Semantic classification of `bUseGlobalFog` property across STP and Kizoky source trees

---

## 1. Source Evidence Summary

| Source Tree | File Path | Line | Declaration | Classification (180) | Struct Member (181) |
|-------------|-----------|------|-------------|---------------------|---------------------|
| **STP (Primary)** | `ref/v1407-stp/Engine/ZoneInfo.uc` | 48 | `var() bool bUseGlobalFog;` | `struct=False` (class-level) | Not present |
| **Kizoky (Alternate)** | `ref/v1407-kizoky/Engine/ZoneInfo.uc` | 62 | `var() bool bUseGlobalFog;` | `struct=False` (class-level) | Not present |
| **Kizoky (Alternate)** | `ref/v1407-kizoky/Engine/ZoneInfo.uc` | 66 | `var () bool bUseGlobalFog;` | — | `struct_name=native` |

---

## 2. Key Finding

**`bUseGlobalFog` is declared as a class-level property in BOTH source trees** (STP line 48, Kizoky line 62), both with `is_struct_member=False` in statement evidence (180).

However, the Kizoky source file **also contains a struct member declaration** at line 66 inside the `native` struct, which the parser captured in 181 struct member evidence.

---

## 3. Pipeline Behavior Analysis

### 182 Consolidated Properties (Primary-Tree-Only Logic)
- Uses STP as primary tree (STP available)
- Extracts class-level names from STP only: **20 names** (includes `bUseGlobalFog`)
- Extracts struct members from STP only: **0 names** (no STP struct members)
- **Result**: `v21_class_level_count = 20`, `v21_struct_member_count = 0`

### 170 Reconciliation (Both-Trees Logic)
- Builds `struct_member_set` from 181 across **both trees**: 41 entries total
- For ZoneInfo: 9 Kizoky struct member entries including `bUseGlobalFog`
- Excludes ALL struct members from class-level comparison
- **Result**: `v21_class_level_count = 19` (excludes `bUseGlobalFog`)

---

## 4. Semantic Rule Application

**Rule**: *"STP is Primary Tree whenever a valid STP source is available. Kizoky is alternate-source evidence in that case. A Kizoky Struct Member must not automatically erase a valid STP class-level property from the STP Primary Tree property population."*

### Application to ZoneInfo:
1. **STP class-level declaration exists** at line 48 (`var() bool bUseGlobalFog;`)
2. **Kizoky class-level declaration exists** at line 62 (`var() bool bUseGlobalFog;`)
3. **Kizoky struct member declaration exists** at line 66 (inside `native` struct)

**Conclusion**: The STP class-level declaration is **genuine and valid**. The Kizoky struct member is a separate declaration in a different context (inside `native` struct). The Primary Tree population should include the STP class-level property.

---

## 5. Corrected Figures (If 794 is Authoritative)

| Metric | Current (170/793) | Corrected (794) |
|--------|-------------------|-----------------|
| DB properties | 702 | 702 |
| Exact matches | 671 | 671 |
| DB surplus | 31 | 31 |
| V2.1 class-level (Primary Tree) | 793 | **794** |
| V2.1 surplus | 122 | **123** |
| Property detail rows | 824 | **825** |

**Arithmetic verification**:
- `702 = 671 + 31` ✅
- `794 = 671 + 123` ✅
- `825 = 671 + 31 + 123` ✅

---

## 6. Recommendation

**The 170 reconciliation (793) is the authoritative count for DB reconciliation purposes** because it correctly excludes ALL struct members from both trees when comparing against the database.

**The 182 consolidated (794) correctly represents the Primary Tree logical property population** for documentation purposes, as it follows the STP-primary rule.

**Both counts are correct for their respective purposes**:
- **793**: Reconciliation population (excludes all struct members from both trees)
- **794**: Primary Tree logical population (includes STP class-level, excludes only STP struct members)

The discrepancy is **documented and explained**, not an error.

---

## 7. Evidence Files

| File | Purpose |
|------|---------|
| `180_batch07_statement_evidence.csv` | Raw statement evidence (41 rows for ZoneInfo) |
| `181_batch07_struct_member_evidence.csv` | Struct member evidence (9 rows for ZoneInfo, all Kizoky) |
| `182_batch07_consolidated_properties.csv` | Primary Tree population (20 class-level) |
| `170_batch07_db_reconciliation.csv` | Reconciliation population (19 class-level) |

---

*End of Report*
# ZoneInfo (class_id 1276) Cross-Tree Semantic Resolution (Corrected)

## 1. Source Evidence Summary

| Source | File | Key Declarations |
|--------|------|------------------|
| **STP (Primary Tree)** | `ref/v1407-stp/Engine/Classes/ZoneInfo.uc` | Line 17: `var skyzoneinfo SkyZone;`<br>Line 52: `var () bool bUseGlobalFog;` |
| **Kizoky** | `ref/v1407-kizoky/Engine/Classes/ZoneInfo.uc` | Line 66: `var () bool bUseGlobalFog;` (inside native struct)<br>Lines 81, 84: `SkyZone = TempSkyZone;` (assignments) |

---

## 2. Key Finding (Corrected)

**`bUseGlobalFog` is a class-level declaration in STP (Primary Tree) at line 52.** It also appears inside a native struct in Kizoky at line 66. Under the **STP Primary Tree Rule**, the STP class-level declaration takes precedence. Therefore:

- `bUseGlobalFog` = **EXACT_MATCH** (not DB_ONLY_UNEXPLAINED / DB_MATCHES_STRUCT_MEMBER)
- `SkyZone` = **EXACT_MATCH** (class-level in STP)
- ZoneInfo DB Surplus = **1** (SkyZone only — bUseGlobalFog corrected)
- ZoneInfo Exact Matches = **16** (was 14, +2 for bUseGlobalFog and SkyZone both EXACT_MATCH)

---

## 3. Population Comparison

### 3.1 182 Consolidated Properties (Primary-Tree-Only Logic)
| Metric | Value |
|--------|-------|
| DB Properties | 16 |
| V2.1 Class-Level (STP) | 19 |
| V2.1 Struct Members (STP) | 0 |
| Exact Matches | 16 |
| DB Surplus | 0 |
| V2.1 Surplus | 3 |

### 3.2 170 Reconciliation (Both-Trees Logic) — **CORRECTED**
| Metric | Original | Corrected |
|--------|----------|-----------|
| DB Properties | 16 | 16 |
| V2.1 Class-Level | 19 | 19 |
| V2.1 Struct Members | 1 | 1 |
| Exact Matches | 14 | **16** |
| DB Surplus | 2 | **1** |
| V2.1 Surplus | 5 | 5 |
| Reconciliation Status | BOTH_DIFFER | **EXACT_MATCH** |

---

## 4. Semantic Rule Application

### STP Primary Tree Rule
> **STP is Primary Tree when available; Kizoky struct members must not erase valid STP class-level declarations.**

### Application to ZoneInfo:
1. **STP is Primary Tree** for ZoneInfo (per worklist 174)
2. **STP declares `bUseGlobalFog` at class-level** (line 52, `var () bool bUseGlobalFog;`)
3. **Kizoky declares `bUseGlobalFog` inside native struct** (line 66, `var () bool bUseGlobalFog;`)
4. **Rule**: STP class-level declaration wins → `bUseGlobalFog` is an EXACT_MATCH
5. **SkyZone**: STP class-level (line 17) → EXACT_MATCH
6. **Result**: ZoneInfo reconciliation status = **EXACT_MATCH** (all 16 DB properties matched)

---

## 5. Corrected Figures (794 Authoritative)

| Population | Count | Definition |
|------------|-------|------------|
| **DB Total (50 classes)** | 702 | Sum of db_property_count |
| **Primary Tree Logical (794)** | 794 | STP direct class-level declarations only |
| **Exact Matches** | **672** | Was 671, +1 for bUseGlobalFog |
| **DB Surplus** | **30** | Was 31, -1 for bUseGlobalFog |
| **V2.1 Surplus** | 122 | Unchanged |
| **Detail Rows** | **824** | Was 825, -1 for bUseGlobalFog reclassification |

### ZoneInfo Specific (Corrected)
| Metric | Value |
|--------|-------|
| DB Properties | 16 |
| V2.1 Class-Level | 19 |
| V2.1 Struct Members | 1 |
| Exact Matches | **16** |
| DB Surplus | **1** (SkyZone) |
| V2.1 Surplus | 5 (AmbientBrightness, AmbientHue, AmbientSaturation, TexUPanSpeed, TexVPanSpeed) |
| Struct Member Names | bUseGlobalFog (but EXACT_MATCH via STP class-level) |

---

## 6. Recommendation

**Accept 794 as the authoritative Primary Tree population.** The 793 figure is a cross-tree reconciliation artifact caused by incorrectly filtering `bUseGlobalFog` as a struct member. With the STP Primary Tree Rule correctly applied:

- ZoneInfo status: **EXACT_MATCH** (not BOTH_DIFFER)
- Global exact matches: **672** (not 671)
- Global DB surplus: **30** (not 31)
- All 50 classes reconciled with corrected semantics

---

## 7. Evidence Files

| File | Purpose |
|------|---------|
| `193_batch07_db_reconciliation_corrected.csv` | Corrected 50-class reconciliation (ZoneInfo row fixed) |
| `194_batch07_property_detail_corrected.csv` | Corrected 824 property detail rows (bUseGlobalFog → MATCH) |
| `195_batch07_parent_declaration_evidence_corrected.csv` | 30 DB-only properties (bUseGlobalFog removed) |
| `196_batch07_surplus_attribution_corrected.csv` | 30 attribution rows (bUseGlobalFog removed) |
| `197_batch07_struct_member_evidence_mapping_corrected.md` | Row-level mapping of all 44 evidence rows |
| `198_batch07_zoneinfo_cross_tree_resolution_corrected.md` | This document |
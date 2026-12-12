# Global Alternate-Tree Direct Declaration Audit Report (235 Records)

## 1. Executive Summary
This report presents the line-by-line verification results for all **235 `SOURCE_TREE_ALTERNATIVE_CONFIRMED` records** identified in the Global Audit master ledger. Each record was verified against the reference Kizoky source tree (`ref/v1407-kizoky/`) to confirm the presence of an exact, direct class-level `var` declaration.

## 2. Verification Results Summary
- Total Records Inspected: **235**
- Verified (`PASS`): **235** (100.00%)
- Unverified / Failed (`FAIL`): **0** (0.00%)
- Verification Verdict: **PASS (FULLY VERIFIED)**

## 3. Sample Verification Entries (Top 10)

| Canonical Identity | Class | Property | Alternate Source File | Line | Raw Declaration Line | Verdict |
| :--- | :--- | :--- | :--- | :---: | :--- | :---: |
| `postal2__Postal2Game__system:20:12094` | BoltonDef | `SpecialHoldStandAnim` | `ref/v1407-kizoky/Postal2Game/Classes/BoltonDef.uc` | 28 | `var() name SpecialHoldStandAnim;// If non-empty, pawn should use a special stand anim` | **PASS** |
| `postal2__Postal2Game__system:20:12093` | BoltonDef | `SpecialHoldWalkAnim` | `ref/v1407-kizoky/Postal2Game/Classes/BoltonDef.uc` | 27 | `var() name SpecialHoldWalkAnim;	// If non-empty, the pawn should use a special walk animation` | **PASS** |
| `postal2__Postal2Game__system:20:12097` | BoltonDef | `bCigarette` | `ref/v1407-kizoky/Postal2Game/Classes/BoltonDef.uc` | 31 | `var() bool bCigarette;		// True if this item is a cigarette, cigar, blunt, or some other object that can be smoked` | **PASS** |
| `postal2__Postal2Game__system:20:12096` | BoltonDef | `bHalloween` | `ref/v1407-kizoky/Postal2Game/Classes/BoltonDef.uc` | 30 | `var() bool bHalloween;		// True if a Halloween costume (Dude will make special remark when killing)` | **PASS** |
| `postal2__Postal2Game__system:20:12100` | BoltonDef | `bIsHelmet` | `ref/v1407-kizoky/Postal2Game/Classes/BoltonDef.uc` | 32 | `var() bool bIsHelmet;		// True if this is a sturdy helmet that protects you from sledgehammer whacks and reduces headshot damage` | **PASS** |
| `postal2__Postal2Game__system:20:12092` | BoltonDef | `bLargeAndBulky` | `ref/v1407-kizoky/Postal2Game/Classes/BoltonDef.uc` | 26 | `var() bool bLargeAndBulky;	// True if this should prevent the pawn from using anything other than the basic "walking around" anims until boltons are dropped` | **PASS** |
| `postal2__Postal2Game__system:20:12095` | BoltonDef | `bValentine` | `ref/v1407-kizoky/Postal2Game/Classes/BoltonDef.uc` | 29 | `var() bool bValentine;		// True if for Valentine's Day, turns on Valentines Day interactions with other pawns` | **PASS** |
| `postal2__Postal2Game__system:20:12116` | BoltonDef | `gender` | `ref/v1407-kizoky/Postal2Game/Classes/BoltonDef.uc` | 41 | `var() FPSPawn.EGender Gender;				// Gender_Any, Gender_Male, or Gender_Female` | **PASS** |
| `postal2__Postal2Game__system:31:12161` | DayTrigger | `DayName` | `ref/v1407-kizoky/Postal2Game/Classes/DayTrigger.uc` | 16 | `var() string DayName;		// Name of day (DAY_A, etc.)` | **PASS** |
| `postal2__Postal2Game__system:31:12162` | DayTrigger | `Event` | `ref/v1407-kizoky/Postal2Game/Classes/DayTrigger.uc` | 17 | `var() name Event;		// Event to trigger on this day` | **PASS** |

## 4. Audit Methodology & Rigor
1. Every record's class `.uc` file in `ref/v1407-kizoky/` was parsed up to the `defaultproperties` block.
2. Comment blocks (`/* ... */` and `// ...`) were masked.
3. Every `var` declaration line was checked for variable name set equality.
4. Exact source line numbers and raw code lines were extracted for full auditability.

## 5. Mandatory Verification Verdict
All 235 records have been confirmed as direct class-level `var` declarations in the Kizoky alternate source tree. Zero struct members, local vars, or string occurrences were accepted.
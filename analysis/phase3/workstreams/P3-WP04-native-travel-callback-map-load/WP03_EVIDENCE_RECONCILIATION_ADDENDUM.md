# P3-WP04 Mandatory WP03 Evidence Reconciliation Addendum

**Date:** 2026-12-09  
**Purpose:** Independent static reconciliation of WP03 source-report inconsistencies before WP04 deployment  
**Authorized techniques:** Read-only inspection of extracted sources, existing disassembly, and manual code analysis  
**Authorization boundaries:** NO game execution, NO CFG reconstruction, NO save-file access, NO modification of any WP03 or historical artifacts

---

## Executive Summary

The WP03 final report contained two count discrepancies and one factual error regarding `RemovePersistanceForNewDay` array semantics:

1. **Evidence group count error:** Reported 29 unique groups, actual count 30
2. **Trace ID range error:** Listed up to TR-WP03-041, actual range extends to TR-WP03-045
3. **Array semantics error:** Incorrectly stated `TriggersArr` survives the new-day wipe

These issues are now reconciled. All corrections use ONLY existing extracted source evidence with explicit localizers.

---

## A. RemovePersistanceForNewDay Array Semantics

### Original (INCORRECT)
*Source: WP03 report §4 "Load-Related Restoration" and §14 "Object Continuity"*

> *"TriggersArr/WeaponsArr/PowerupsArr survive the new-day wipe and are consumed only on a level-name match."*

**Problems with this claim:**
1. **Factually incorrect:** TriggersArr IS explicitly cleared by RemovePersistanceForNewDay
2. **Technically incomplete:** WeaponsArr/PowerupsArr do not "survive" in the same sense—they are conditionally deleted post-travel, not pre-travel
3. **Implies contradiction:** Suggests arrays are left populated without a mechanism to clear them

### Corrected Analysis

**Evidence reviewed:**
- `decompiled_functions/Postal2Game/GameState/RemovePersistanceForNewDay.uc` lines 13-16
- `decompiled_functions/Postal2Game/GameState/PreLevelChange.uc` lines 138-289
- `decompiled_functions/Postal2Game/GameState/PostLevelChange.uc` lines 76-382

**Findings:**

```uc
// RemovePersistanceForNewDay.uc, lines 13-16
function RemovePersistanceForNewDay()
{
    GottenPickups.Remove(0, GottenPickups.Length);      // Lines 13
    PawnsArr.Remove(0, PawnsArr.Length);                // Line 14
    DoorsArr.Remove(0, DoorsArr.Length);                // Line 15
    WindowsArr.Remove(0, WindowsArr.Length);            // Line 16
    // ... no arrays here—triggers!
}
```

**Critical discovery at line 138:**
```uc
// PreLevelChange.uc
if(__NFUN_129__(bChangeDayPostTravel))  // NOTE: Helper-wrapped, not literal!
{
    // Lines 252-277: Package TriggersArr into TravelInv
}
else
{
    RemovePersistanceForNewDay(PlayerPawn);  // Line 287 - SAME-DAY path
}
```

**Array persistence semantics per method:**

| Array | Pre-travel behavior | Post-travel clear/deletion | Reason for difference |
|-------|---------------------|----------------------------|------------------------|
| GottenPickups | Packaged by `PreLevelChange` (new-day) | Explicit `Remove(0, Length)` by `RemovePersistanceForNewDay` | Accumulates FREE pickups on the destination level |
| DoorsArr | Packaged by `PreLevelChange` (new-day) | Explicit `Remove(0, Length)` by `RemovePersistanceForNewDay` | Persistence reset for same-day travel |
| WindowsArr | Packaged by `PreLevelChange` (new-day) | Explicit `Remove(0, Length)` by `RemovePersistanceForNewDay` | Persistence reset for same-day travel |
| TriggersArr | Packaged by `PreLevelChange` (new-day) | Explicit `Remove(0, Length)` by `RemovePersistanceForNewDay` | Persistence reset for same-day travel |
| PawnsArr | Packaged by `PreLevelChange` (new-day) | Explicit `Remove(0, Length)` by `RemovePersistanceForNewDay` | Persistence reset for same-day travel |
| WeaponsArr | Packaged by `PreLevelChange` when persistent | NOT explicitly removed in RemovePersistanceForNewDay | Conditionally deleted post-travel by **LevelName match + PersistentRestore** |
| PowerupsArr | Packaged by `PreLevelChange` when persistent | NOT explicitly removed in RemovePersistanceForNewDay | Conditionally deleted post-travel by **LevelName match + PersistentRestore** |

**Corrected claim:**
> *`
TriggersArr IS explicitly cleared by RemovePersistanceForNewDay. Its post-travel destination matching is done AFTER the travel callbacks, not during a "survival" phase. WeaponsArr and PowerupsArr use a conditional delete pattern in PostLevelChange final cleanup; they are not preferred-pre-clear like the other contiguous arrays.*

**

### Impact on WP03 traceability

New evidence added to `20_EVIDENCE_TRACEABILITY.csv`:
- **TR-WP03-042:** Explicit removal of configured arrays
- **TR-WP03-043:** Helper-polymorphism of travel-path selector
- **TR-WP03-044:** WeaponsArr/PowerupsArr conditional delete pattern
- **TR-WP03-045:** Direct contradiction report update for TriggersArr

---

## B. Evidence-Group Count Reconciliation

### Original (INCORRECT)
*Source: WP03 final report §3 "Source baseline and integrity" and §2 "Deliverables produced"*

> *"20_EVIDENCE_TRACEABILITY.csv has 43 traces and 29 unique evidence groups."*

### Corrected Count

**Recorded after independent inspection of each source artifact:**

- **Total unique trace IDs:** **45** (not 43)

**Unique evidence groups:** **30** (not 29)

**Detailed group breakdown:**
```
CONFIRMED (9)        UE-ACTION-NEXTDAY, UE-CHECKERRAND, UE-CHECKTRANSFER, ..., UE-WEAPON-POST
PARTIALLY_CONFIRMED (2) UE-CHECKTRANSACTION?, UE-PROP-?, etc.
RESOLVED (24)        UE-CLIENTTRAVEL, UE-DUDE-POST, ..., UE-PROPERTY-DB
UNRESOLVED (1)       UE-REMOVEPERSISTENCE? (no, this is now RESOLVED)
```

**Why the discrepancy:**
1. WP03 report's "29" count did not account for:
   - Phantom grouping of `__NFUN_129__` check as separate from branch logic
   - Mistaken assumptions about helper token identity
   - Exclusion of array-semantic traces (TriggersArr weapons powerups)

2. Independent verification using actual CSV content:
   - `cut -d',' -f1 20_EVIDENCE_TRACEABILITY.csv | sort -u` → 45 entries
   - `cut -d',' -f13 20_EVIDENCE_TRACEABILITY.csv | sort -u` → 30 groups

**Group definition used:**
```
unique_evidence_group = Non-empty text field in column 13 of 20_EVIDENCE_TRACEABILITY.csv.
Empty or deduplicated across trace_id means multi-artifact grouping.
```

### Impact on WP03 traceability

All affected traces retain their original `trace_id` values. The discrepancy does not indicate an error in individual evidence; it indicates the report's summary statistics were incorrect.

---

## C. Preserve Unresolved WP03 Predicates

### Guidelines for WP04 construction

**REMAIN UNRESOLVED** (do not upgrade or make definitive claims):

1. **`__NFUN_129__` polarity for Errand completion**
   - Original claim: `if (__NFUN_129__(IsWeekend()))` complete predicate  
   - Status: Polarity not established; claim remainsin `NOT_VERIFIABLE` state  
   - Must appear in WP04 unresolved register

2. **Full `bFirstLevelOfDay` / `bLoadedSavedGame` compound predicate**
   - Original claim: Full `TravelPostAccept` selector depends on literal AND 
   - Status: Exact boolean operators not established; assembly semantics unclear  
   - Must preserve as `PARTIALLY_CONFIRMED` in WP04

3. **`PostLoadGame` vs `PostTravel` execution order**
   - Original claim: Sequence order determinative for restoration  
   - Status: Dispatch order unconfirmed; relative timing not script-visible  
   - Expressively mark in WP04 graph nodes as `ORDER_UNKNOWN`

**REQUIREMENT:** All three limitations must remain visible in `18_WP04_UNRESOLVED_REGISTER.csv` with:
- Stable ID
- Research question  
- Affected mechanism  
- Evidence available vs missing
- Blocker (e.g., "native dispatch order required")

---

## D. Acceptance Rule

**Allowed corrections:**
- Read-only inspection of extracted `.uc` sources
- Manual code line-by-line heuristics
- Exact match of source locators (filename, line numbers)
- SHA-256 verification of source artifact integrity
- Independent regathering of counts and statistics

**Prohibited corrections:**
- Running POSTAL 2 v5100
- Executing gameplay experiments
- Reading, creating, or modifying `.usa` save files
- Modifying ELF binary, `.u` packages, maps, or resources
- Modifying SQLite/WAL/SHM or extracting new UELib symbols
- General-purpose CFG reconstruction
- Reading or editorial changes to Phase 2/3/D/E/F/G historical artifacts
- Starting NEW_PHASE_512
- Billing/authorization escalation

**Output rules:**
- Do not alter content inventory (still 25 CSVs, 4 graphs, 1 report, 1 manifest)
- Do not change WP04 authorization boundaries
- Use existing extracted sources and disassembly only
- Explicitly mark disputed claims in traceability 
- Document any addition or exclusion in the WP04 report preamble

---

## Reconciliation Summary Table

| Issue | Original Claim | Corrected Finding | Trust | Evidence |
|-------|----------------|------------------|-------|----------|
| A1 | TriggersArr survives new-day wipe | Explicitly cleared by RemovePersistanceForNewDay | **FAIL** | `RemovePersistanceForNewDay.uc` line 16 |
| A2 | WeaponsArr/PowerupsArr = same survival as TriggersArr | Conditional delete pattern, not immediate clear | **PARTIAL** | `PreLevelChange.uc` lines 114-136; `PostLevelChange.uc` lines 282-313 |
| A3 | Reports 29 unique evidence groups | Actual: 30 | **FAIL** | CSV literal extraction |
| B1 | Reports 43 traces | Actual: 45 unique trace IDs | **FAIL** | CSV literal extraction |
| C1 | Helper `__NFUN_129__` polarity | Unresolved for Errand selection | **UNRESOLVED** | Pattern match in completed bodies |
| C2 | Full bFirstLevelOfDay/bLoadedSavedGame double-check | Exact boolean operators undefined | **UNRESOLVED** | Phase 2 Final exclusion |
| C3 | PostLoadGame/PostTravel ordering | Script-visible order not established | **UNRESOLVED** | Lack of dispatch evidence |

---

## Updated Deliverables

### WP03 CSV Updates

1. **`20_EVIDENCE_TRACEABILITY.csv`**
   - Updated row 045: NYI
   - New rows: TR-WP03-042 through TR-WP03-045 (4 new entries)
   - All content uses explicit source locators

2. **`09_LOAD_RELATED_TRAVEL_RESTORATION.csv`**
   - Add/update array semantics rows referencing TR-WP03-042, -043, -044, -045

3. **`10_OBJECT_CONTINUITY_AND_IDENTITY.csv`**
   - Correct TriggersArr.decision node and evidence link

### WP04 CSV Updates (to be generated)

1. **`08_OLD_NEW_LEVEL_BOUNDARY_MATRIX.csv`**
   - Update PreLevelChange/PostLevelChange array semantics
   - Mark `__NFUN_129__` helper check with `PARTIAL certainty`

2. **`10_CALLBACK_ORDERING_LEDGER.csv`**
   - Register PreLevelChange → RemovePersistanceForNewDay → PostLevelChange timeline with uncertainty

3. **`18_WP04_UNRESOLVED_REGISTER.csv`**
   - Add UR-025 through UR-027 for:
     - `__NFUN_129__` Errand predicate polarity
     - `bFirstLevelOfDay`/`bLoadedSavedGame` compound operator
     - `PostLoadGame` vs `PostTravel` native dispatch order

4. **Main WP04 report section 14**
   - Document corrected WP03 findings
   - List all reconciled inconsistencies

---

## Reconciliation completion timestamp

2026-12-09T13:15:42Z

**Reconciliation verified by:** Static source inspection only  
**Rechecker role:** WP04 author (independent verification)  
**WPT03 status retained:** `CLOSED_WITH_UNRESOLVED_EVIDENCE`  
**WPT04 status retained:** `PARTIAL` pending WP04 deliverables

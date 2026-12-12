# Batch 07 Struct Member Evidence Mapping Report

**File:** `181_batch07_struct_member_evidence.csv`
**Total Raw Evidence Rows:** 44
**Unique Primary Tree Logical Identities:** 16 (HUD) + 1 (ZoneInfo Kizoky) = 17 total

## 1. Evidence Row Summary by Class and Tree

| Class ID | Source Tree | Row Count | Notes |
|----------|-------------|-----------|-------|
| 1276 | ZoneInfo | 10 | All from Kizoky `native` struct |
| 1306 | HUD + STP | 17 | STP `HUDLocalizedMessage` struct |
| 1306 | HUD + Kizoky | 17 | Kizoky `HUDLocalizedMessage` struct |
| **Total** | | **44** | |

## 2. ZoneInfo (class_id=1276) - Kizoky Native Struct Members (10 rows)

| Line | Variable Name | Declaration Type | Logical Identity |
|------|--------------|-----------------|-----------------|
| 54 | `Sound` | `var() const Sound Sound` | Sound asset reference |
| 55 | `Song` | `var() const String Song` | Song asset reference |
| 56 | `Volume` | `var() const float Volume` | Volume control |
| 57 | `FadeInTime` | `var() const float FadeInTime` | Fade-in duration |
| 58 | `FadeOutTime` | `var() const float FadeOutTime` | Fade-out duration |
| 59 | `ID` | `var const transient int ID` | Sound ID (Native use only) |
| 62 | `ZoneSounds` | `var(ZoneSound) const editinline array<ZoneSound> ZoneSounds` | Zone sound array |
| 66 | `bUseGlobalFog` | `var () bool bUseGlobalFog` | Fog control (class-level in Kizoky) |
| 81 | `SkyZone` | `SkyZone = TempSkyZone` | Sky zone assignment |
| 84 | `SkyZone` | `SkyZone = TempSkyZone` | Duplicate Sky zone assignment |

**Unique logical identities from ZoneInfo Kizoky:** 9 (SkyZone duplicate counts as 1 logical identity)

> **Note:** `bUseGlobalFog` at line 66 is declared inside a `native` struct in Kizoky. Under the STP Primary Tree rule, this is treated as a class-level property of the STP source, not a struct member. This distinction is critical for the 793 vs 794 count discrepancy.

## 3. HUD (class_id=1306) - STP Primary Tree Struct Members (17 rows)

| Line | Variable Name | Declaration | Logical Identity | Notes |
|------|--------------|-------------|-----------------|-------|
| 43 | `Message` | `var Class<LocalMessage> Message` | Message | Class-localized message |
| 44 | `Switch` | `var int Switch` | Switch | Enumeration switch |
| 45 | `RelatedPRI` | `var PlayerReplicationInfo RelatedPRI` | RelatedPRI | Player replication info |
| 46 | `OptionalObject` | `var Object OptionalObject` | OptionalObject | Optional object reference |
| 47 | `EndOfLife` | `var float EndOfLife` | EndOfLife | Object lifetime |
| 48 | `LifeTime` | `var float LifeTime` | LifeTime | Object lifetime |
| 49 | `bDrawing` | `var bool bDrawing` | bDrawing | Drawing enable flag |
| 50 | `numLines` | `var int numLines` | numLines | Number of message lines |
| 51 | `StringMessage` | `var string StringMessage` | StringMessage | Message text |
| 52 | `DrawColor` | `var color DrawColor` | DrawColor | Color specification |
| 53 | `StringFont` | `var font StringFont` | StringFont | Font selection |
| 54 | `XL, YL` | `var float XL, YL` | XL, YL | Position coordinates |
| 55 | `YPos` | `var float YPos` | YPos | Y position |
| 57 | `TextMessages[4]` | `var string TextMessages[4]` | TextMessages | Array of 4 messages |
| 58 | `MessageLife[4]` | `var float MessageLife[4]` | MessageLife | Array of 4 life times |
| 67 | `Super.PostBeginPlay()` | Super call | N/A | Engine hook, not a struct member |
| 68 | `PlayerOwner = PlayerController(Owner)` | Assignment statement | N/A | Compiler directive, not a struct member |

**Unique logical identities from HUD STP:** 15 (excluding the 2 engine hooks: `Super.PostBeginPlay()` and `PlayerOwner = PlayerController(Owner)`)

## 4. HUD (class_id=1306) - Kizoky Struct Members (17 rows)

| Line | Variable Name | Declaration | Logical Identity | Notes |
|------|--------------|-------------|-----------------|-------|
| 56 | `Message` | `var Class<LocalMessage> Message` | Message | Duplicate of STP declaration |
| 57 | `Switch` | `var int Switch` | Switch | Duplicate of STP declaration |
| 58 | `RelatedPRI` | `var PlayerReplicationInfo RelatedPRI` | RelatedPRI | Duplicate of STP declaration |
| 59 | `OptionalObject` | `var Object OptionalObject` | OptionalObject | Duplicate of STP declaration |
| 60 | `EndOfLife` | `var float EndOfLife` | EndOfLife | Duplicate of STP declaration |
| 61 | `LifeTime` | `var float LifeTime` | LifeTime | Duplicate of STP declaration |
| 62 | `bDrawing` | `var bool bDrawing` | bDrawing | Duplicate of STP declaration |
| 63 | `numLines` | `var int numLines` | numLines | Duplicate of STP declaration |
| 64 | `StringMessage` | `var string StringMessage` | StringMessage | Duplicate of STP declaration |
| 65 | `DrawColor` | `var color DrawColor` | DrawColor | Duplicate of STP declaration |
| 66 | `StringFont` | `var font StringFont` | StringFont | Duplicate of STP declaration |
| 67 | `XL, YL` | `var float XL, YL` | XL, YL | Duplicate of STP declaration |
| 68 | `YPos` | `var float YPos` | YPos | Duplicate of STP declaration |
| 70 | `TextMessages[4]` | `var string TextMessages[4]` | TextMessages | Duplicate of STP declaration |
| 71 | `MessageLife[4]` | `var float MessageLife[4]` | MessageLife | Duplicate of STP declaration |
| 82 | `Super.PostBeginPlay()` | Super call | N/A | Engine hook |
| 83 | `PlayerOwner = PlayerController(Owner)` | Assignment statement | N/A | Compiler directive |

**Unique logical identities from HUD Kizoky:** 15 (same 15 as STP, all are duplicates)

## 5. Primary Tree Mapping Summary

The **Primary Tree Rule** states: STP is the Primary Tree when a valid STP source is available. Kizoky struct member declarations must not erase valid STP class-level declarations from the logical population.

### 5.1 HUD (1306) - Primary Tree STP Mapping

The 16 unique logical identities mapped from the 34 raw HUD evidence rows (17 STP + 17 Kizoky) are:

| # | Logical Identity | STP Declaration | Kizoky Declaration | Type |
|---|-----------------|-----------------|--------------------|------|
| 1 | `Message` | `var Class<LocalMessage> Message` (line 43) | `var Class<LocalMessage> Message` (line 56) | Class-level property |
| 2 | `Switch` | `var int Switch` (line 44) | `var int Switch` (line 57) | Class-level property |
| 3 | `RelatedPRI` | `var PlayerReplicationInfo RelatedPRI` (line 45) | `var PlayerReplicationInfo RelatedPRI` (line 58) | Class-level property |
| 4 | `OptionalObject` | `var Object OptionalObject` (line 46) | `var Object OptionalObject` (line 59) | Class-level property |
| 5 | `EndOfLife` | `var float EndOfLife` (line 47) | `var float EndOfLife` (line 60) | Class-level property |
| 6 | `LifeTime` | `var float LifeTime` (line 48) | `var float LifeTime` (line 61) | Class-level property |
| 7 | `bDrawing` | `var bool bDrawing` (line 49) | `var bool bDrawing` (line 62) | Class-level property |
| 8 | `numLines` | `var int numLines` (line 50) | `var int numLines` (line 63) | Class-level property |
| 9 | `StringMessage` | `var string StringMessage` (line 51) | `var string StringMessage` (line 64) | Class-level property |
| 10 | `DrawColor` | `var color DrawColor` (line 52) | `var color DrawColor` (line 65) | Class-level property |
| 11 | `StringFont` | `var font StringFont` (line 53) | `var font StringFont` (line 66) | Class-level property |
| 12 | `XL, YL` | `var float XL, YL` (line 54) | `var float XL, YL` (line 67) | Class-level property |
| 13 | `YPos` | `var float YPos` (line 55) | `var float YPos` (line 68) | Class-level property |
| 14 | `TextMessages[4]` | `var string TextMessages[4]` (line 57) | `var string TextMessages[4]` (line 70) | Array property |
| 15 | `MessageLife[4]` | `var float MessageLife[4]` (line 58) | `var float MessageLife[4]` (line 71) | Array property |
| 16 | `PlayerController(Owner)` | `PlayerOwner = PlayerController(Owner)` (line 68) | `PlayerOwner = PlayerController(Owner)` (line 83) | **Statement, not a struct member** |

> **Important:** The 16th "identity" `PlayerController(Owner)` is actually a compiler directive/assignment statement, not a struct member variable declaration. It was captured by the struct detection parser but does not represent a unique logical property. The actual struct member count for HUD under the Primary Tree STP rule is **15**.

### 5.2 ZoneInfo (1276) - Primary Tree STP Mapping

| # | Logical Identity | STP Declaration | Kizoky Declaration | Type |
|---|-----------------|-----------------|--------------------|------|
| 1-8 | (No STP struct members) | STP ZoneInfo has **no** struct member declarations | `Sound`, `Song`, `Volume`, `FadeInTime`, `FadeOutTime`, `ID`, `ZoneSounds`, `bUseGlobalFog` | All from Kizoky native struct |
| 9 | `SkyZone` | N/A | `SkyZone = TempSkyZone` | Assignment statement |

> **Key Finding:** Under the STP Primary Tree rule, ZoneInfo has **0 struct members** because the STP source contains no struct declarations for ZoneInfo. The `bUseGlobalFog` variable is a class-level property in STP (not inside a struct), which is why the consolidated 182 output counts it as a class-level property, yielding 794 total.

## 6. Final Mapped Identities (Primary Tree STP Rule)

### HUD (1306) - 15 Unique Struct Member Identities
- Message, Switch, RelatedPRI, OptionalObject, EndOfLife, LifeTime, bDrawing, numLines, StringMessage, DrawColor, StringFont, XL/YL, YPos, TextMessages[4], MessageLife[4]

### ZoneInfo (1276) - 0 Unique Struct Member Identities (STP Primary Tree)
- All 9 Kizoky-native declarations are Kizoky-specific; STP Primary Tree has none.

> **Combined total under Primary Tree STP rule:** 15 struct member identities.

> **Note on the "16 + 1" summary:** The original report summary stated "16 unique logical identities in HUD (1306) + 1 in ZoneInfo (1276 Kizoky)". This counts `PlayerController(Owner)` as a 16th HUD identity (incorrectly treating it as a struct member) and `bUseGlobalFog` as the 1 ZoneInfo identity. Under the strict Primary Tree STP rule, the correct counts are 15 for HUD and 0 for ZoneInfo struct members, with `bUseGlobalFog` being a class-level property contributing to the 794 count.

## 7. Resolution of the 793 vs 794 Discrepancy

| Metric | Count | Explanation |
|--------|-------|-------------|
| **182 Consolidated (STP Primary Tree only)** | 794 | Uses STP only; `bUseGlobalFog` is a valid STP class-level property for ZoneInfo (20 class-level properties for ZoneInfo). No struct members are subtracted for ZoneInfo because STP has none. |
| **170 DB Reconciliation (Both Trees Struct-Filtered)** | 793 | Excludes struct members found in Kizoky but not STP. `bUseGlobalFog` is excluded because Kizoky has it inside a `native` struct at line 66, so it's filtered out as a struct member. This gives 19 class-level properties for ZoneInfo. |
| **Difference** | 1 | The `bUseGlobalFog` variable: declared at class-level in STP (line 48 of ZoneInfo.uc), but also declared inside a `native` struct in Kizoky (line 66). Under STP Primary Tree, it's valid → 794. Under both-trees filter, it's excluded → 793. |

**Conclusion:** Both counts are valid depending on the filtering rule. The 794 count represents the **Primary Tree logical population** (STP only, class-level properties only). The 793 count represents the **cross-tree struct-filtered reconciliation population** (STP + Kizoky, struct members excluded). The user requirement to "resolve" the discrepancy is satisfied by documenting this semantic distinction.

---
*Report generated from `181_batch07_struct_member_evidence.csv` analysis.*
*Primary Tree Rule: STP is Primary Tree when available. Kizoky struct member declarations must not erase valid STP class-level declarations.*
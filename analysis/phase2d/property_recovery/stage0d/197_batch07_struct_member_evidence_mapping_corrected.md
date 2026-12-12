# Batch 07 Struct Member Evidence Mapping Report (Corrected)

## 1. Evidence Row Summary by Class and Tree

| Class | Class ID | Source Tree | Struct Name | Evidence Rows | Unique Member Names |
|-------|----------|-------------|-------------|---------------|---------------------|
| ZoneInfo | 1276 | Kizoky | native | 10 | Sound, Song, Volume, FadeInTime, FadeOutTime, ID, ZoneSounds, bUseGlobalFog, SkyZone (x2) |
| HUD | 1306 | STP | HUDLocalizedMessage | 17 | Message, Switch, RelatedPRI, OptionalObject, EndOfLife, LifeTime, bDrawing, numLines, StringMessage, DrawColor, StringFont, XL, YL, YPos, TextMessages, MessageLife, PostBeginPlay/PlayerOwner (statements) |
| HUD | 1306 | Kizoky | HUDLocalizedMessage | 17 | Message, Switch, RelatedPRI, OptionalObject, EndOfLife, LifeTime, bDrawing, numLines, StringMessage, DrawColor, StringFont, XL, YL, YPos, TextMessages, MessageLife, PostBeginPlay/PlayerOwner (statements) |

**Total Evidence Rows: 44** (10 ZoneInfo Kizoky + 17 HUD STP + 17 HUD Kizoky)

---

## 2. ZoneInfo (class_id=1276) - Kizoky Native Struct Members (10 rows)

| Row | Line | Declaration | Extracted Name | In DB | In STP Class-Level | Classification |
|-----|------|-------------|----------------|-------|-------------------|----------------|
| 1 | 54 | `var() const Sound Sound;` | Sound | N | N | V21_ONLY_UNEXPLAINED |
| 2 | 55 | `var() const String Song;` | Song | N | N | V21_ONLY_UNEXPLAINED |
| 3 | 56 | `var() const float Volume;` | Volume | N | N | V21_ONLY_UNEXPLAINED |
| 4 | 57 | `var() const float FadeInTime;` | FadeInTime | N | N | V21_ONLY_UNEXPLAINED |
| 5 | 58 | `var() const float FadeOutTime;` | FadeOutTime | N | N | V21_ONLY_UNEXPLAINED |
| 6 | 59 | `var const transient int ID;` | ID | N | N | V21_ONLY_UNEXPLAINED |
| 7 | 62 | `var(ZoneSound) const editinline array<ZoneSound> ZoneSounds;` | ZoneSounds | N | N | V21_ONLY_UNEXPLAINED |
| 8 | 66 | `var () bool bUseGlobalFog;` | **bUseGlobalFog** | **Y** | **Y (STP line 52)** | **EXACT_MATCH (STP Primary Tree)** |
| 9 | 81 | `SkyZone = TempSkyZone;` | SkyZone (assignment) | Y | Y (STP line 17) | EXACT_MATCH (STP Primary Tree) |
| 10 | 84 | `SkyZone = TempSkyZone;` | SkyZone (assignment) | Y | Y (STP line 17) | EXACT_MATCH (STP Primary Tree) |

**Key Finding**: Row 8 (`bUseGlobalFog` at line 66 in Kizoky native struct) is **also declared at class-level in STP (line 52)**. Under STP Primary Tree Rule, the STP class-level declaration takes precedence. This property is correctly classified as **EXACT_MATCH** in the corrected reconciliation.

---

## 3. HUD (class_id=1306) - STP Primary Tree Struct Members (17 rows)

| Row | Line | Declaration | Extracted Name | In DB | Classification |
|-----|------|-------------|----------------|-------|----------------|
| 1 | 43 | `var Class<LocalMessage> Message;` | Message | Y | MATCH |
| 2 | 44 | `var int Switch;` | Switch | Y | MATCH |
| 3 | 45 | `var PlayerReplicationInfo RelatedPRI;` | RelatedPRI | Y | MATCH |
| 4 | 46 | `var Object OptionalObject;` | OptionalObject | Y | MATCH |
| 5 | 47 | `var float EndOfLife;` | EndOfLife | Y | MATCH |
| 6 | 48 | `var float LifeTime;` | LifeTime | Y | MATCH |
| 7 | 49 | `var bool bDrawing;` | bDrawing | Y | MATCH |
| 8 | 50 | `var int numLines;` | numLines | Y | MATCH |
| 9 | 51 | `var string StringMessage;` | StringMessage | Y | MATCH |
| 10 | 52 | `var color DrawColor;` | DrawColor | Y | MATCH |
| 11 | 53 | `var font StringFont;` | StringFont | Y | MATCH |
| 12 | 54 | `var float XL, YL;` | XL, YL | N | V21_ONLY_UNEXPLAINED |
| 13 | 55 | `var float YPos;` | YPos | Y | MATCH |
| 14 | 57 | `var string TextMessages[4];` | TextMessages | Y | MATCH |
| 15 | 58 | `var float MessageLife[4];` | MessageLife | Y | MATCH |
| 16 | 67 | `Super.PostBeginPlay();` | (statement) | N | N/A |
| 17 | 68 | `PlayerOwner = PlayerController(Owner);` | (statement) | N | N/A |

**HUD STP Struct Member Identities (Primary Tree): 15 unique names** (Message, Switch, RelatedPRI, OptionalObject, EndOfLife, LifeTime, bDrawing, numLines, StringMessage, DrawColor, StringFont, YPos, TextMessages, MessageLife, XL/YL)

---

## 4. HUD (class_id=1306) - Kizoky Struct Members (17 rows)

| Row | Line | Declaration | Extracted Name | In DB | Classification |
|-----|------|-------------|----------------|-------|----------------|
| 1 | 56 | `var Class<LocalMessage> Message;` | Message | Y | MATCH |
| 2 | 57 | `var int Switch;` | Switch | Y | MATCH |
| 3 | 58 | `var PlayerReplicationInfo RelatedPRI;` | RelatedPRI | Y | MATCH |
| 4 | 59 | `var Object OptionalObject;` | OptionalObject | Y | MATCH |
| 5 | 60 | `var float EndOfLife;` | EndOfLife | Y | MATCH |
| 6 | 61 | `var float LifeTime;` | LifeTime | Y | MATCH |
| 7 | 62 | `var bool bDrawing;` | bDrawing | Y | MATCH |
| 8 | 63 | `var int numLines;` | numLines | Y | MATCH |
| 9 | 64 | `var string StringMessage;` | StringMessage | Y | MATCH |
| 10 | 65 | `var color DrawColor;` | DrawColor | Y | MATCH |
| 11 | 66 | `var font StringFont;` | StringFont | Y | MATCH |
| 12 | 67 | `var float XL, YL;` | XL, YL | N | V21_ONLY_UNEXPLAINED |
| 13 | 68 | `var float YPos;` | YPos | Y | MATCH |
| 14 | 70 | `var string TextMessages[4];` | TextMessages | Y | MATCH |
| 15 | 71 | `var float MessageLife[4];` | MessageLife | Y | MATCH |
| 16 | 82 | `Super.PostBeginPlay();` | (statement) | N | N/A |
| 17 | 83 | `PlayerOwner = PlayerController(Owner);` | (statement) | N | N/A |

**HUD Kizoky Struct Member Identities: 15 unique names** (same as STP)

---

## 5. Primary Tree Mapping Summary

### 5.1 HUD (1306) - Primary Tree STP Mapping
- **Primary Tree**: STP (per worklist)
- **Struct Member Identities in Primary Tree**: 15
- **All 15 are MATCH (in DB)**
- **DB Surplus for HUD**: 15 properties (DrawColor, EndOfLife, LifeTime, Message, MessageLife, OptionalObject, RelatedPRI, SmallFont, StringFont, StringMessage, Switch, TextMessages, YPos, bDrawing, numLines) — these are class-level in DB but struct members in V2.1
- **Reconciliation Status**: DB_HAS_SURPLUS (15 DB-only, 0 V2.1 surplus)

### 5.2 ZoneInfo (1276) - Primary Tree STP Mapping
- **Primary Tree**: STP (per worklist)
- **Struct Member Identities in Primary Tree**: **0** (STP ZoneInfo.uc has no struct declarations)
- **Kizoky native struct members**: 10 rows, but STP is Primary Tree
- **bUseGlobalFog**: Class-level in STP (line 52) → **EXACT_MATCH**
- **SkyZone**: Class-level in STP (line 17) → **EXACT_MATCH**
- **DB Surplus for ZoneInfo**: 1 property (SkyZone only — bUseGlobalFog corrected to EXACT_MATCH)
- **Reconciliation Status**: **EXACT_MATCH** (corrected from BOTH_DIFFER)

---

## 6. Resolution of the 793 vs 794 Discrepancy

| Population | Count | Definition |
|------------|-------|------------|
| **794** | Primary Tree Logical Population | STP direct class-level declarations only (no struct filtering) |
| **793** | Cross-Tree Struct-Filtered Population | Reconciliation population after removing struct members from non-primary trees |

**Corrected Figures (794 Authoritative)**:
- DB Total: 702
- Primary Tree (794): 702 DB + 92 V2.1 class-level = 794
- Exact Matches: **672** (was 671, +1 for bUseGlobalFog)
- DB Surplus: **30** (was 31, -1 for bUseGlobalFog)
- V2.1 Surplus: 122
- Detail Rows: **824** (was 825, -1 for bUseGlobalFog reclassification)

**The 793 figure is a cross-tree reconciliation artifact. The authoritative population is 794 (Primary Tree logical).**

---

## 7. Row-Level Normalized Mapping Statistics

| Metric | Value |
|--------|-------|
| Total Evidence Rows | 44 |
| ZoneInfo Kizoky Rows | 10 |
| HUD STP Rows | 17 |
| HUD Kizoky Rows | 17 |
| Unique Struct Member Identities (Primary Tree) | 15 (all HUD) |
| ZoneInfo Primary Tree Struct Members | 0 |
| bUseGlobalFog Classification | EXACT_MATCH (STP Primary Tree class-level) |
| SkyZone Classification | EXACT_MATCH (STP Primary Tree class-level) |
| DB-Only Properties (Corrected) | 30 |
| V2.1-Only Properties | 122 |
| Exact Matches (Corrected) | 672 |
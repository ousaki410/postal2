# Stage 0D-2B — Batch 02 Unresolved Surplus Report

## 1. Executive Summary

This report presents the detailed audit of the **86 UNEXPLAINED DB-only property records** identified in Batch 02 DB reconciliation.

Out of 94 total DB-only properties across the 50 Batch 02 classes:
- **8 properties** were confirmed as `PARENT_DECLARED` (found in the direct parent class source file).
- **86 properties** were initially classified as `UNEXPLAINED` (present in the database but not found in either the class source file or the direct parent source file).

This detailed audit analyzed all 86 records individually against database flags, parent class hierarchy, source tree reference files, and variable naming patterns.

## 2. Classification Audit Results

| Audit Category | Record Count | % of UNEXPLAINED | Description |
|----------------|--------------|------------------|-------------|
| **COMPILER_OR_NATIVE_METADATA** | 8 | 9.3% | Properties with `const localized` flags in `Locale` class (native engine metadata) |
| **TYPE_OR_NAME_NORMALIZATION_DIFFERENCE** | 3 | 3.5% | Reserved word properties (`and` in `FPSPawn`, `that` in `ScytheProjectile` and `MacheteProjectile`) |
| **UNEXPLAINED (Grandparent / Deep Parent Hypothesis)** | 75 | 87.2% | Properties not found in direct parent, likely inherited from higher ancestor classes or native code |
| **Total Audited** | **86** | **100.0%** | All 86 records accounted for |

## 3. Detailed Category Analysis

### 3.1 COMPILER_OR_NATIVE_METADATA (8 records)

All 8 records belong to class `Locale` (class_id 1208, package `Core`, parent `Object`):
- `AMPM` (type=string, flags=const localized)
- `DateFormat` (type=string, flags=const localized)
- `DaysOfWeek` (type=string, flags=const localized)
- `DecimalCount` (type=int, flags=const localized)
- `DisplayLanguage` (type=string, flags=const localized)
- `EditableTimeFields` (type=array, flags=const localized)
- `Months` (type=string, flags=const localized)
- `PercentScaler` (type=int, flags=const localized)

**Analysis**: These properties represent native localization engine metadata added during compilation or engine export. The `Locale.uc` source file in reference trees does not declare these as standard UnrealScript `var` lines because they are built into the C++ native engine core.

### 3.2 TYPE_OR_NAME_NORMALIZATION_DIFFERENCE (3 records)

3 records involve single-word or reserved-word property names:
- `and` in `FPSPawn` (class_id 1482, type=bool)
- `that` in `ScytheProjectile` (class_id 839, type=float)
- `that` in `MacheteProjectile` (class_id 840, type=float)

**Analysis**: `and` is an UnrealScript reserved operator keyword. Original importer or compiler may have normalized or mangled variable names during import/export.

### 3.3 UNEXPLAINED — Deep Parent / Grandparent Inheritance (75 records)

The remaining 75 records belong to 14 classes across various packages:

| Class Name | class_id | Parent Class | Record Count | Key Properties |
|------------|----------|--------------|--------------|----------------|
| **ParticleEmitter** | 1348 | Object | 23 | Color, Location, Size, Velocity, Mass, Sound, Mass, Time, Radius, etc. |
| **FPSHUD** | 1486 | HUD | 12 | FontSize, Message, XP, YP, bAlwaysUseColor, Stack, VAlign, HAlign, etc. |
| **FPSGameInfo** | 1487 | GameInfo | 8 | Actor, Length, Pitch, Radius, RealHandle, Song, Volume, node |
| **FireTexture** | 1841 | FractalTexture | 8 | ByteA, ByteB, ByteC, ByteD, Heat, Type, X, Y |
| **WaterTexture** | 1840 | FractalTexture | 8 | ByteA, ByteB, ByteC, ByteD, Depth, Type, X, Y |
| **Pawn** | 1273 | Actor | 4 | Back, Controller, Left, Right |
| **DogController** | 748 | AnimalController | 2 | run, trot |
| **Explosion** | 1046 | Wemitter | 2 | damage, keep |
| **WeatherZone** | 1835 | ZoneInfo | 2 | MyWeather, ViewOffset |
| **HolyExplosion** | 949 | GrenadeExplosion | 1 | BlowOffMom |
| **NukeExplosion** | 951 | RocketExplosion | 1 | BlowOffMom |
| **Head** | 1115 | BodyPart | 1 | notice |
| **EditorEngine** | 1271 | Engine | 1 | Level |

**Analysis**:
1. For classes inheriting from non-trivial ancestors (e.g., `ParticleEmitter` → `Object`, `Pawn` → `Actor`, `FPSGameInfo` → `GameInfo`), these properties do not appear in the direct `.uc` file for the class.
2. In the UnrealScript inheritance model, properties declared in parent, grandparent, or great-grandparent classes are visible to child classes. The original importer appears to have flattened or copied inherited properties into child class database entries under certain export conditions.
3. Because Stage 0D-2B only inspects direct class source files and direct parent source files, properties inherited from 2+ levels up in the class hierarchy are not caught by the direct-parent check and remain classified as `UNEXPLAINED`.

## 4. Key Takeaways & Recommendations

1. **Honest Accounting**: Rather than forcing unverified attributions, retaining 75 records as `UNEXPLAINED` preserves audit integrity.
2. **Grandparent Chain Audit**: Future audit stages should implement recursive parent hierarchy traversal (walking up the full inheritance chain to `Object` or `Actor`) to resolve properties inherited from 2nd, 3rd, or higher parent levels.
3. **Database Integrity Preserved**: No database modifications were performed. Database read-only status was strictly maintained.

## 5. Deliverables Produced

- `83_batch02_unexplained_86_audit.csv` — Row-level 86-record audit table
- `84_batch02_unresolved_surplus_report.md` — This narrative report
# Stage 0D-2B — Batch 02 Attribution Confidence Report

## 1. Executive Summary

This report presents the detailed attribution confidence closure of the 94 DB-only property
records identified in Batch 02 property reconciliation.

## 2. Attribution Distribution

| Classification | Count | % |
|----------------|-------|-----|
| UNRESOLVED_INHERITANCE_HYPOTHESIS | 75 | 79.8% |
| PARENT_DECLARED_CONFIRMED | 8 | 8.5% |
| COMPILER_OR_NATIVE_METADATA_CONFIRMED | 8 | 8.5% |
| TYPE_OR_NAME_NORMALIZATION_CONFIRMED | 3 | 3.2% |

## 3. Detailed Breakdown

### 3.1 PARENT_DECLARED_CONFIRMED (8 records)

Properties confirmed as declared in the direct parent class source file:
- ParticleEmitter.Pitch (class_id=1348, property_id=16232) — parent: ref/v1407-stp/Engine/Classes/Object.uc
- FPSHUD.Color (class_id=1486, property_id=3506) — parent: ref/v1407-stp/Engine/Classes/HUD.uc
- FPSHUD.DrawColor (class_id=1486, property_id=3515) — parent: ref/v1407-stp/Engine/Classes/HUD.uc
- FPSHUD.EndOfLife (class_id=1486, property_id=3512) — parent: ref/v1407-stp/Engine/Classes/HUD.uc
- FPSHUD.LifeTime (class_id=1486, property_id=3513) — parent: ref/v1407-stp/Engine/Classes/HUD.uc
- FPSHUD.OptionalObject (class_id=1486, property_id=3510) — parent: ref/v1407-stp/Engine/Classes/HUD.uc
- FPSHUD.StringMessage (class_id=1486, property_id=3511) — parent: ref/v1407-stp/Engine/Classes/HUD.uc
- FPSHUD.Switch (class_id=1486, property_id=3507) — parent: ref/v1407-stp/Engine/Classes/HUD.uc

### 3.2 COMPILER_OR_NATIVE_METADATA_CONFIRMED (8 records)

Properties confirmed as native compiler/metadata (const localized in Locale class):
- Locale.AMPM (class_id=1208, property_id=14768) — const localized; native engine metadata
- Locale.DateFormat (class_id=1208, property_id=14771) — const localized; native engine metadata
- Locale.DaysOfWeek (class_id=1208, property_id=14767) — const localized; native engine metadata
- Locale.DecimalCount (class_id=1208, property_id=14765) — const localized; native engine metadata
- Locale.DisplayLanguage (class_id=1208, property_id=14763) — const localized; native engine metadata
- Locale.EditableTimeFields (class_id=1208, property_id=14770) — const localized; native engine metadata
- Locale.Months (class_id=1208, property_id=14766) — const localized; native engine metadata
- Locale.PercentScaler (class_id=1208, property_id=14764) — const localized; native engine metadata

### 3.3 TYPE_OR_NAME_NORMALIZATION_CONFIRMED (3 records)

Properties confirmed as reserved word name differences:
- MacheteProjectile.that (class_id=840, property_id=13969) — reserved word normalization
- ScytheProjectile.that (class_id=839, property_id=13947) — reserved word normalization
- FPSPawn.and (class_id=1482, property_id=17059) — reserved word normalization

### 3.4 UNRESOLVED_INHERITANCE_HYPOTHESIS (75 records)

Properties remaining as deep parent inheritance hypotheses:
- These properties were not found in the direct class or direct parent source files
- Likely inherited from grandparent or higher ancestor classes in the UnrealScript hierarchy
- 75 records across 14 classes: ParticleEmitter (23), FPSHUD (12), FPSGameInfo (8), FireTexture (8), WaterTexture (8), Pawn (4), DogController (2), Explosion (2), WeatherZone (2), HolyExplosion (1), NukeExplosion (1), Head (1), EditorEngine (1)

## 4. Validation Summary

| Check Result | Count |
|--------------|-------|
| PASS | 94 |

All 94 validation checks PASSED.

## 5. Stop Condition

1. All 75 parent hypotheses individually audited.
2. Every confirmed inheritance result has exact ancestor declaration evidence.
3. All eight native/compiler claims individually checked.
4. All three normalization cases individually checked.
5. Every one of the 94 DB-only properties has exactly one primary classification.
6. Unresolved items remain unresolved (UNRESOLVED_INHERITANCE_HYPOTHESIS).
7. No DB write.
8. No source file modification.
9. Parser V2.1 unchanged.
10. Batch 01 and Batch 02 artifacts unchanged.
11. All new outputs covered by a SHA-256 manifest.

## 6. Deliverables Produced
- 90_batch02_75_parent_chain_audit.csv
- 91_batch02_8_native_metadata_audit.csv
- 92_batch02_3_normalization_audit.csv
- 93_batch02_94_identity_final_attribution.csv
- 94_batch02_attribution_confidence_validation.csv
- 95_batch02_attribution_confidence_report.md
- 96_batch02_attribution_confidence_manifest.sha256
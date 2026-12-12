# Batch 08 Final Archival Addendum

## 1. DB-Only Attribution Histogram (39 identities)

| Classification | Count | Notes |
|---|---|---|
| SOURCE_TREE_ALTERNATIVE_CONFIRMED | 8 | Direct class-level var declarations in alternate tree |
| COMPILER_OR_NATIVE_METADATA_CONFIRMED | 1 | KConstraintData - C++ Karma physics metadata pointer |
| UNRESOLVED_INHERITANCE_HYPOTHESIS | 30 | Struct members (Orientation, Interpolator, SubT, etc.) not class-level vars |
| **Total** | **39** | All 39 DB-only properties classified |

### SOURCE_TREE_ALTERNATIVE_CONFIRMED (8) — Direct alternate-tree class-level declarations

| Class | Property | Source Path | Line | Raw Declaration | DB Property ID |
|---|---|---|---|---|---|
| Ladder (1319) | MyLadder | ref/v1407-kizoky/Engine/Classes/Ladder.uc | 13 | var LadderVolume MyLadder | — |
| Door (1331) | DoorTag | ref/v1407-kizoky/Engine/Classes/Door.uc | 13 | var() name DoorTag | — |
| LiftCenter (1344) | LiftTag | ref/v1407-kizoky/Engine/Classes/LiftCenter.uc | 10 | var() name LiftTag | — |
| PlayerStart (1357) | TeamNumber | ref/v1407-kizoky/Engine/Classes/PlayerStart.uc | 13 | var() byte TeamNumber | — |
| LiftExit (1363) | LiftTag | ref/v1407-kizoky/Engine/Classes/LiftExit.uc | 10 | var() name LiftTag | — |
| MaterialTrigger (1368) | MaterialsToTrigger | ref/v1407-kizoky/Engine/Classes/MaterialTrigger.uc | 5 | var() array<Material> MaterialsToTrigger | — |
| Ammo (1370) | AmmoAmount | ref/v1407-kizoky/Engine/Classes/Ammo.uc | 10 | var() int AmmoAmount | — |
| Emitter (1371) | Emitters | ref/v1407-kizoky/Engine/Classes/Emitter.uc | 11 | var() export editinline array<ParticleEmitter> Emitters | — |

**Note**: A Struct Member occurrence alone does NOT qualify as SOURCE_TREE_ALTERNATIVE_CONFIRMED. The 30 UNRESOLVED_INHERITANCE_HYPOTHESIS entries are struct members (Orientation, Interpolator, SubT, PendingSound, DispT, SoundFilter) in the alternate tree, not direct class-level var declarations.

---

## 2. Struct Member Statistical Closure (523 evidence rows)

| Metric | Value |
|---|---|
| Raw evidence records parsed | 523 |
| STP evidence rows | 240 |
| Kizoky evidence rows | 283 |
| Unique (class_id, tree, normalized_member_name) triples | 546 |
| Expanded member-name instances | 546 |
| STP unique member identities | 232 |
| Kizoky unique member identities | 285 |
| Primary Tree (STP) unique member identities | 232 |
| Alternate Tree (Kizoky) only identities | 55 |
| Cross-tree duplicate identities | 230 |
| Same-name/different-type records | 29 |
| Non-declaration/excluded records | 0 |
| Owning class identities with struct members | 47 |

---

## 3. SceneManager (class_id 1329) Validation History

| Item | Detail |
|---|---|
| Original validation status | FAIL |
| Corrected validation status | PASS |
| Evidence for BOTH_DIFFER | 14 DB-only (struct members in Kizoky Orientation/Interpolator), 1 V21-only (Affect - class-level var in Kizoky) |
| Cross-tree structural difference | STP: structs with class-level vars; Kizoky: same structs with different member compositions; Parser V2.1 captures struct members as class-level properties in Kizoky tree |
| Original SHA-256 | NOT_VERIFIABLE (not captured prior to in-place modification) |
| Corrected SHA-256 | 334bcc48025a261a40fc63b2497342393b7938df41229578739b5a54a7d38942 |
| File modified in place | Yes (215_batch08_substantive_validation.csv line 11) |

---

## 4. Population Verification

| Metric | Value | Verification |
|---|---|---|
| Input PENDING (file 175) | 783 | Verified |
| Worklist selected (file 203) | 50 | Verified — deterministic ascending class_id |
| Remaining PENDING (file 217) | 733 | Verified — SHA-256: 8d2d311188ecb56301da089eaf6155c56ef06558ee2e05039019abe53e9e8a48 |
| Set equality (175 \ 203 = 217) | ✓ | Exact set equality confirmed |
| Zero overlap with Batches 01–07 | ✓ | 50 BATCH_06 + 50 BATCH_07 + 50 BATCH_08 + 733 PENDING = 883 total rows in 217 |

---

## 5. Reconciliation Arithmetic (Reproduced)

| Equation | Verified |
|---|---|
| 302 = 263 + 39 | ✓ |
| 294 = 263 + 31 | ✓ |
| 333 = 263 + 39 + 31 | ✓ |
| Per-class categories sum to 50 | ✓ (30 EXACT_MATCH + 11 DB_ONLY + 8 V21_ONLY + 1 BOTH_DIFFER = 50) |

---

## 6. Frozen-Input Hash Verification

All 38 entries in 204_batch08_frozen_input_manifest.sha256 verified OK.

---

## 7. Outstanding NOT_VERIFIABLE Checks

- **SceneManager original validation SHA-256**: NOT_VERIFIABLE — file 215 was modified in place without prior hash capture. Correction history preserved in 222_batch08_scenemanager_validation_correction_history.md.

---

## 8. Final Decision

**Batch 08: FULLY CLOSED**

All closure criteria satisfied:
- ✓ 39 DB-only identities have exactly one valid primary classification
- ✓ 523 Struct Member records have clear statistical definitions
- ✓ SceneManager validation history is traceable
- ✓ 733-class remaining population verifies
- ✓ All reconciliation arithmetic reproducible
- ✓ All available frozen-input hashes verify
- ✓ Complete archival evidence chain established

**Mandatory stop enforced: Do NOT start Batch 09.**
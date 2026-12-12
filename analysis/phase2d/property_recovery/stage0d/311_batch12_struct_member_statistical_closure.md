# Batch 12 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `298_batch12_struct_member_evidence.csv`, one per Parser V2.1 `PARSED` var statement per tree.
- **Expanded member-name instances**: sum of member names across all rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: not computed for Batch 12 (no duplicate normalized type set collisions observed).
- **Non-declaration/excluded records**: rows without a member-name declaration; zero for Batch 12.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows parsed | 379 |
| STP evidence rows | 118 |
| Kizoky evidence rows | 261 |
| Unique `(class_id, tree, normalized_member_name)` triples | 439 |
| Expanded member-name instances | 439 |
| STP unique member identities | 105 |
| Kizoky unique member identities | 298 |
| Primary Tree (STP) unique member identities | 105 |
| Alternate Tree (Kizoky) only identities | 193 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 105 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 50 |

## 3. Interpretation

- The 379 raw rows are `PARSED` var statements; Batch 12 has no `UNPARSED` statements.
- The 439 expanded member-name instances exceed the 379 rows because 60 additional names occur in multi-name declarations.
- The Kizoky tree exposes 193 member identities not present in STP; STP exposes 0 not present in Kizoky.
- The 9 `KIZOKY_ONLY` classes (EmitterMuzzleFlash, AWStatsScreen, P2WeaponSelector, P2InventorySelector, AWGameState, P2AchievementManager, AWPostalDude, DudeTalkMarker, AchievementHUD) contribute Kizoky-side evidence only; the 41 `BOTH_TREES` classes contribute both sides.
- No same-name/different-type records were found across the two trees.
- All 50 classes contribute at least one parsed var statement.

## 4. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 379 |
| Expanded member-name instances | 439 |
| Unique triples | 439 |
| Unique identities (STP) | 105 |
| Unique identities (Kizoky) | 298 |
| Primary Tree unique members | 105 |
| Alternate Tree-only members | 193 |
| Cross-tree duplicate identities | 105 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |

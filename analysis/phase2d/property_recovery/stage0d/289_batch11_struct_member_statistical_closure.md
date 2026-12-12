# Batch 11 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `276_batch11_struct_member_evidence.csv`, one per Parser V2.1 `PARSED` var statement per tree.
- **Expanded member-name instances**: sum of member names across all rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: not computed for Batch 11 (no duplicate normalized type set collisions observed).
- **Non-declaration/excluded records**: rows without a member-name declaration; zero for Batch 11.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows parsed | 249 |
| STP evidence rows | 112 |
| Kizoky evidence rows | 137 |
| Unique `(class_id, tree, normalized_member_name)` triples | 253 |
| Expanded member-name instances | 253 |
| STP unique member identities | 102 |
| Kizoky unique member identities | 118 |
| Primary Tree (STP) unique member identities | 102 |
| Alternate Tree (Kizoky) only identities | 16 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 102 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 47 |

## 3. Interpretation

- The 249 raw rows are `PARSED` var statements; Batch 11 has no `UNPARSED` statements.
- The 253 expanded member-name instances equal the 249 rows except where multi-name declarations occur.
- The Kizoky tree exposes 16 member identities not present in STP; STP exposes 0 not present in Kizoky.
- Three classes (`SoundRepeater`, `FPSDialog`, `FPSGameState`) contribute no V21-parsed rows: `SoundRepeater` has one `var` statement swallowed by an `#exec` directive; `FPSDialog` and `FPSGameState` declare only struct members.
- No same-name/different-type records were found across the two trees.

## 4. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 249 |
| Expanded member-name instances | 253 |
| Unique triples | 253 |
| Unique identities (STP) | 102 |
| Unique identities (Kizoky) | 118 |
| Primary Tree unique members | 102 |
| Alternate Tree-only members | 16 |
| Cross-tree duplicate identities | 102 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |

# Batch 10 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `253_batch10_struct_member_evidence.csv`, one per Parser V2.1 `PARSED` var statement per tree.
- **Expanded member-name instances**: sum of member names across all rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: `(class_id, member_name)` pairs present in both trees with non-identical normalized type sets, computed from the frozen source scan.
- **Non-declaration/excluded records**: rows without a member-name declaration; zero for Batch 10.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows parsed | 580 |
| STP evidence rows | 263 |
| Kizoky evidence rows | 317 |
| Unique `(class_id, tree, normalized_member_name)` triples | 590 |
| Expanded member-name instances | 590 |
| STP unique member identities | 257 |
| Kizoky unique member identities | 306 |
| Primary Tree (STP) unique member identities | 257 |
| Alternate Tree (Kizoky) only identities | 50 |
| STP-only identities | 1 |
| Cross-tree duplicate identities | 256 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 50 |

## 3. Interpretation

- The 580 raw rows are `PARSED` var statements; they include class-level declarations recovered by Parser V2.1.
- The 590 expanded member-name instances exceed the 580 rows because some statements declare multiple names.
- The STP and Kizoky trees are closely aligned for this batch: 256 names are shared, 1 are STP-only, and 50 are Kizoky-only.
- No same-name/different-type records were found across the two trees using normalized parser types.
- One `UNPARSED` statement (`PawnSpawner`, Kizoky tree) is recorded in `252` but excluded from `253`; it is not a member-name declaration recovered by Parser V2.1.

## 4. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 580 |
| Expanded member-name instances | 590 |
| Unique triples | 590 |
| Unique identities (STP) | 257 |
| Unique identities (Kizoky) | 306 |
| Primary Tree unique members | 257 |
| Alternate Tree-only members | 50 |
| Cross-tree duplicate identities | 256 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |

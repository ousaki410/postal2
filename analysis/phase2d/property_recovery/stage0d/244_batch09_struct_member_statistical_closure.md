# Batch 09 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `231_batch09_struct_member_evidence.csv`, one per Parser V2.1 `PARSED` var statement per tree.
- **Expanded member-name instances**: sum of member names across all rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: `(class_id, member_name)` pairs present in both trees with non-identical normalized type sets, computed from the frozen source scan.
- **Non-declaration/excluded records**: rows without a member-name declaration; zero for Batch 09.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows parsed | 734 |
| STP evidence rows | 367 |
| Kizoky evidence rows | 367 |
| Unique `(class_id, tree, normalized_member_name)` triples | 811 |
| Expanded member-name instances | 811 |
| STP unique member identities | 383 |
| Kizoky unique member identities | 386 |
| Primary Tree (STP) unique member identities | 383 |
| Alternate Tree (Kizoky) only identities | 7 |
| STP-only identities | 4 |
| Cross-tree duplicate identities | 379 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 50 |

## 3. Interpretation

- The 734 raw rows are `PARSED` var statements; they include both class-level declarations and struct members. They are not all struct members.
- The 811 expanded member-name instances exceed the 734 rows because some statements declare multiple names (for example, `var int A, B;`).
- The STP and Kizoky trees are nearly identical for this batch: 379 names are shared, 4 are STP-only, and 7 are Kizoky-only.
- No same-name/different-type records were found across the two trees using normalized parser types.
- Six `UNPARSED` statements (Combiner `Material1`, `Material2`, `Mask`, in both trees) are recorded in `230` but excluded from `231`; they are not member-name declarations recovered by Parser V2.1.

## 4. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 734 |
| Expanded member-name instances | 811 |
| Unique triples | 811 |
| Unique identities (STP) | 383 |
| Unique identities (Kizoky) | 386 |
| Primary Tree unique members | 383 |
| Alternate Tree-only members | 7 |
| Cross-tree duplicate identities | 379 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |

# Batch 13 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `320_batch13_struct_member_evidence.csv`, one per Parser V2.1 statement per tree (including `UNPARSED`).
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: not computed for Batch 13 (no duplicate normalized type set collisions observed).
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 5 for Batch 13.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 463 |
| `PARSED` evidence rows | 458 |
| `UNPARSED` evidence rows | 5 |
| STP evidence rows | 163 |
| Kizoky evidence rows | 300 |
| Unique `(class_id, tree, normalized_member_name)` triples | 463 |
| Expanded member-name instances | 463 |
| STP unique member identities | 151 |
| Kizoky unique member identities | 260 |
| Primary Tree unique member identities | 234 |
| Alternate Tree (Kizoky) only identities | 110 |
| STP-only identities | 1 |
| Cross-tree duplicate identities | 150 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 5 |
| Owning class identities with at least one parsed var statement | 50 |

## 3. Interpretation

- The 463 raw rows comprise 458 `PARSED` var statements and 5 `UNPARSED` array-type declarations.
- The 463 expanded member-name instances equal the 463 unique `(class_id, tree, name)` triples; no duplicate normalized name occurs within a class/tree in this batch.
- The Kizoky tree exposes 110 member identities not present in STP; STP exposes 1 not present in Kizoky.
- The 22 `KIZOKY_ONLY` classes contribute Kizoky-side evidence only; the 28 `BOTH_TREES` classes contribute both sides.
- No same-name/different-type records were found across the two trees.
- All 50 classes contribute at least one parsed var statement.

## 4. Preserved Parser Limitations

The following statements were `UNPARSED` and are preserved in `318`, `319`, and `320`:

- `DialogLoader` (1867, STP) line 31
- `DialogLoader` (1867, Kizoky) line 31
- `UrethraWeapon` (1912, Kizoky) line 72
- `MultiPickup` (1935, STP) line 14
- `MultiPickup` (1935, Kizoky) line 14

They are not counted as V21 properties and are not used to explain DB-only identities.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 463 |
| Expanded member-name instances | 463 |
| Unique triples | 463 |
| Unique identities (STP) | 151 |
| Unique identities (Kizoky) | 260 |
| Primary Tree unique members | 234 |
| Alternate Tree-only members | 110 |
| Cross-tree duplicate identities | 150 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 5 |

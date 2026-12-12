# Batch 23 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `541_batch23_struct_member_evidence.csv`, one per Parser V2.1 statement per tree.
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows.
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: 0 in Batch 23.
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 0.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 293 |
| `PARSED` evidence rows | 293 |
| `UNPARSED` evidence rows | 0 |
| STP evidence rows | 146 |
| Kizoky evidence rows | 147 |
| Unique `(class_id, tree, normalized_member_name)` triples | 314 |
| Expanded member-name instances | 314 |
| STP unique member identities | 137 |
| Kizoky unique member identities | 139 |
| Primary Tree unique member identities | 137 |
| Alternate Tree (Kizoky) only identities | 2 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 137 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 33 |
| DB-only struct-member identities | 14 |
| Struct-member declaration locators | 14 |

## 3. Interpretation

- The 293 raw rows comprise 293 `PARSED` var statements and 0 `UNPARSED` statements.
- The 314 expanded member-name instances equal the 314 unique `(class_id, tree, name)` triples.
- The Kizoky tree exposes 2 member names not present in STP; STP exposes 0 not in Kizoky.
- 33 of 33 classes contribute at least one parsed var statement.
- Batch 23 has 14 DB-only struct-member identities: `NotifyInfo` (2), `LODLevel` (5), and `AttachSocket` (7). They remain `UNRESOLVED_INHERITANCE_HYPOTHESIS`.

## 4. Preserved Parser Limitations

No `UNPARSED` statements occurred in Batch 23. No active class-level declaration was missed by Parser V2.1 in this batch.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 293 |
| Expanded member-name instances | 314 |
| Unique triples | 314 |
| Unique identities (STP) | 137 |
| Unique identities (Kizoky) | 139 |
| Primary Tree unique members | 137 |
| Alternate Tree-only members | 2 |
| Cross-tree duplicate identities | 137 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| DB-only struct-member identities | 14 |
| Struct-member declaration locators | 14 |

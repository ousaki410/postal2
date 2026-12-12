# Batch 16 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `387_batch16_struct_member_evidence.csv`, one per Parser V2.1 statement per tree (including `UNPARSED`).
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: not computed for Batch 16 (no duplicate normalized name collisions observed).
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 0 for Batch 16.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 446 |
| `PARSED` evidence rows | 446 |
| `UNPARSED` evidence rows | 0 |
| STP evidence rows | 206 |
| Kizoky evidence rows | 240 |
| Unique `(class_id, tree, normalized_member_name)` triples | 456 |
| Expanded member-name instances | 456 |
| STP unique member identities | 200 |
| Kizoky unique member identities | 232 |
| Primary Tree unique member identities | 227 |
| Alternate Tree (Kizoky) only identities | 32 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 200 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 50 |

## 3. Interpretation

- The 446 raw rows comprise 446 `PARSED` var statements and 0 `UNPARSED` statements.
- The 456 expanded member-name instances equal the 456 unique `(class_id, tree, name)` triples; no duplicate normalized name occurs within a class/tree in this batch.
- The Kizoky tree exposes 32 member identities not present in STP; STP exposes 0 not present in Kizoky.
- The 10 `KIZOKY_ONLY` classes contribute Kizoky-side evidence only; the 40 `BOTH_TREES` classes contribute both sides; the 0 `STP_ONLY` classes contribute STP-side evidence only.
- 50 of 50 classes contribute at least one parsed var statement.

## 4. Preserved Parser Limitations

No `UNPARSED` statement was produced in Batch 16. The five DB-only `P2EInteraction` identities are struct-member flattenings (`DrawInfo` and `ButtonInfo`), not class-level `var` declarations; they are therefore not counted as V21 class-level properties.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 446 |
| Expanded member-name instances | 456 |
| Unique triples | 456 |
| Unique identities (STP) | 200 |
| Unique identities (Kizoky) | 232 |
| Primary Tree unique members | 227 |
| Alternate Tree-only members | 32 |
| Cross-tree duplicate identities | 200 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |

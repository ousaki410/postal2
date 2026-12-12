# Batch 15 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `364_batch15_struct_member_evidence.csv`, one per Parser V2.1 statement per tree (including `UNPARSED`).
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: not computed for Batch 15 (no duplicate normalized name collisions observed).
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 1 for Batch 15.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 533 |
| `PARSED` evidence rows | 532 |
| `UNPARSED` evidence rows | 1 |
| STP evidence rows | 225 |
| Kizoky evidence rows | 308 |
| Unique `(class_id, tree, normalized_member_name)` triples | 554 |
| Expanded member-name instances | 554 |
| STP unique member identities | 225 |
| Kizoky unique member identities | 305 |
| Primary Tree unique member identities | 303 |
| Alternate Tree (Kizoky) only identities | 80 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 225 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 1 |
| Owning class identities with at least one parsed var statement | 50 |

## 3. Interpretation

- The 533 raw rows comprise 532 `PARSED` var statements and 1 `UNPARSED` inline array-of-struct declaration.
- The 554 expanded member-name instances equal the 554 unique `(class_id, tree, name)` triples; no duplicate normalized name occurs within a class/tree in this batch.
- The Kizoky tree exposes 80 member identities not present in STP; STP exposes 0 not present in Kizoky.
- The 24 `KIZOKY_ONLY` classes contribute Kizoky-side evidence only; the 26 `BOTH_TREES` classes contribute both sides; the 0 `STP_ONLY` classes contribute STP-side evidence only.
- 50 of 50 classes contribute at least one parsed var statement. `ACTION_StealPlayerInventory` (2201) has one parser-unparsed inline declaration and no recovered names from that statement.

## 4. Preserved Parser Limitation

The following statement was `UNPARSED` and is preserved in `362`, `363`, and `364`:

- `ACTION_StealPlayerInventory` (2201, Kizoky) parser start line 10

It is not counted as a V21 property. Any nested members are treated as struct-member flattenings, not class-level declarations.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 533 |
| Expanded member-name instances | 554 |
| Unique triples | 554 |
| Unique identities (STP) | 225 |
| Unique identities (Kizoky) | 305 |
| Primary Tree unique members | 303 |
| Alternate Tree-only members | 80 |
| Cross-tree duplicate identities | 225 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 1 |

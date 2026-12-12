# Batch 14 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `342_batch14_struct_member_evidence.csv`, one per Parser V2.1 statement per tree (including `UNPARSED`).
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: not computed for Batch 14 (no duplicate normalized name collisions observed).
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 1 for Batch 14.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 318 |
| `PARSED` evidence rows | 317 |
| `UNPARSED` evidence rows | 1 |
| STP evidence rows | 149 |
| Kizoky evidence rows | 169 |
| Unique `(class_id, tree, normalized_member_name)` triples | 319 |
| Expanded member-name instances | 319 |
| STP unique member identities | 132 |
| Kizoky unique member identities | 154 |
| Primary Tree unique member identities | 164 |
| Alternate Tree (Kizoky) only identities | 49 |
| STP-only identities | 27 |
| Cross-tree duplicate identities | 105 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 1 |
| Owning class identities with at least one parsed var statement | 49 |

## 3. Interpretation

- The 318 raw rows comprise 317 `PARSED` var statements and 1 `UNPARSED` inline array-of-struct declaration.
- The 319 expanded member-name instances equal the 319 unique `(class_id, tree, name)` triples; no duplicate normalized name occurs within a class/tree in this batch.
- The Kizoky tree exposes 49 member identities not present in STP; STP exposes 27 not present in Kizoky.
- The 12 `KIZOKY_ONLY` classes contribute Kizoky-side evidence only; the 32 `BOTH_TREES` classes contribute both sides; the 6 `STP_ONLY` classes contribute STP-side evidence only.
- 49 of 50 classes contribute at least one parsed var statement. `ClientBeaconReceiver` (2164) has one parser-unparsed inline array-of-struct declaration and no recovered class-level names.
- No same-name/different-type records were found across the two trees.

## 4. Preserved Parser Limitation

The following statement was `UNPARSED` and is preserved in `340`, `341`, and `342`:

- `ClientBeaconReceiver` (2164, STP) parser start line 7

It is not counted as a V21 property. The nested `BeaconInfo` members are treated as struct-member flattenings, not class-level declarations.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 318 |
| Expanded member-name instances | 319 |
| Unique triples | 319 |
| Unique identities (STP) | 132 |
| Unique identities (Kizoky) | 154 |
| Primary Tree unique members | 164 |
| Alternate Tree-only members | 49 |
| Cross-tree duplicate identities | 105 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 1 |

# Batch 22 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `519_batch22_struct_member_evidence.csv`, one per Parser V2.1 statement per tree.
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows.
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: 0 in Batch 22.
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 0.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 1080 |
| `PARSED` evidence rows | 1080 |
| `UNPARSED` evidence rows | 0 |
| STP evidence rows | 532 |
| Kizoky evidence rows | 548 |
| Unique `(class_id, tree, normalized_member_name)` triples | 1150 |
| Expanded member-name instances | 1150 |
| STP unique member identities | 494 |
| Kizoky unique member identities | 510 |
| Primary Tree unique member identities | 494 |
| Alternate Tree (Kizoky) only identities | 16 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 494 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 50 |
| DB-only struct-member identities | 8 |
| Struct-member declaration locators | 8 |

## 3. Interpretation

- The 1080 raw rows comprise 1080 `PARSED` var statements and 0 `UNPARSED` statements.
- The 1150 expanded member-name instances equal the 1150 unique `(class_id, tree, name)` triples.
- The Kizoky tree exposes 16 member names not present in STP; STP exposes 0 not in Kizoky.
- 50 of 50 classes contribute at least one parsed var statement.
- Batch 22 has 8 DB-only struct-member identities: `PlayerMessage` (4) and `MouseCursor` (4). They remain `UNRESOLVED_INHERITANCE_HYPOTHESIS`.

## 4. Preserved Parser Limitations

No `UNPARSED` statements occurred in Batch 22. Five active class-level declarations were missed because they follow `#exec TEXTURE IMPORT` directives; they are recorded as `SOURCE_TREE_ALTERNATIVE_CONFIRMED`, not as parser failures.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 1080 |
| Expanded member-name instances | 1150 |
| Unique triples | 1150 |
| Unique identities (STP) | 494 |
| Unique identities (Kizoky) | 510 |
| Primary Tree unique members | 494 |
| Alternate Tree-only members | 16 |
| Cross-tree duplicate identities | 494 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| DB-only struct-member identities | 8 |
| Struct-member declaration locators | 8 |

# Batch 19 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `453_batch19_struct_member_evidence.csv`, one per Parser V2.1 statement per tree.
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows.
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: 0 in Batch 19.
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 0.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 561 |
| `PARSED` evidence rows | 561 |
| `UNPARSED` evidence rows | 0 |
| STP evidence rows | 177 |
| Kizoky evidence rows | 384 |
| Unique `(class_id, tree, normalized_member_name)` triples | 713 |
| Expanded member-name instances | 713 |
| STP unique member identities | 149 |
| Kizoky unique member identities | 345 |
| Primary Tree unique member identities | 293 |
| Alternate Tree (Kizoky) only identities | 196 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 149 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 50 |
| DB-only struct-member identities | 0 |
| Struct-member declaration locators | 0 |

## 3. Interpretation

- The 561 raw rows comprise 561 `PARSED` var statements and 0 `UNPARSED` statements.
- The 713 expanded member-name instances equal the 713 unique `(class_id, tree, name)` triples.
- The Kizoky tree exposes 196 member names not present in STP; STP exposes 0 not in Kizoky.
- The 23 `KIZOKY_ONLY` classes contribute Kizoky-side evidence only; the 27 `BOTH_TREES` classes contribute both sides.
- 50 of 50 classes contribute at least one parsed var statement.
- Batch 19 has no DB-only struct-member identities.

## 4. Preserved Parser Limitations

No `UNPARSED` statements occurred in Batch 19. No decode failure occurred.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 561 |
| Expanded member-name instances | 713 |
| Unique triples | 713 |
| Unique identities (STP) | 149 |
| Unique identities (Kizoky) | 345 |
| Primary Tree unique members | 293 |
| Alternate Tree-only members | 196 |
| Cross-tree duplicate identities | 149 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| DB-only struct-member identities | 0 |
| Struct-member declaration locators | 0 |

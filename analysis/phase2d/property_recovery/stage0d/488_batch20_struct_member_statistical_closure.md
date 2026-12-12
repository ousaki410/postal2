# Batch 20 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `475_batch20_struct_member_evidence.csv`, one per Parser V2.1 statement per tree.
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows.
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: 0 in Batch 20.
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 0.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 818 |
| `PARSED` evidence rows | 818 |
| `UNPARSED` evidence rows | 0 |
| STP evidence rows | 404 |
| Kizoky evidence rows | 414 |
| Unique `(class_id, tree, normalized_member_name)` triples | 851 |
| Expanded member-name instances | 851 |
| STP unique member identities | 372 |
| Kizoky unique member identities | 381 |
| Primary Tree unique member identities | 378 |
| Alternate Tree (Kizoky) only identities | 9 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 372 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 50 |
| DB-only struct-member identities | 1 |
| Struct-member declaration locators | 2 |

## 3. Interpretation

- The 818 raw rows comprise 818 `PARSED` var statements and 0 `UNPARSED` statements.
- The 851 expanded member-name instances equal the 851 unique `(class_id, tree, name)` triples.
- The Kizoky tree exposes 9 member names not present in STP; STP exposes 0 not in Kizoky.
- The 3 `KIZOKY_ONLY` classes contribute Kizoky-side evidence only; the 47 `BOTH_TREES` classes contribute both sides.
- 50 of 50 classes contribute at least one parsed var statement.
- Batch 20 has 1 DB-only struct-member identity (`UBrowserServerGrid`), with 2 declaration locators. It remains `UNRESOLVED_INHERITANCE_HYPOTHESIS`.

## 4. Preserved Parser Limitations

No `UNPARSED` statements occurred in Batch 20. No decode failure occurred.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 818 |
| Expanded member-name instances | 851 |
| Unique triples | 851 |
| Unique identities (STP) | 372 |
| Unique identities (Kizoky) | 381 |
| Primary Tree unique members | 378 |
| Alternate Tree-only members | 9 |
| Cross-tree duplicate identities | 372 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| DB-only struct-member identities | 1 |
| Struct-member declaration locators | 2 |

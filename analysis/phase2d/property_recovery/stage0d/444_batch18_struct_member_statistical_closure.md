# Batch 18 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `431_batch18_struct_member_evidence.csv`, one per Parser V2.1 statement per tree (including `UNPARSED`).
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: parsed class-level names with the same normalized name but different types within a class/tree; 0 in Batch 18.
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 0 for Batch 18.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 1479 |
| `PARSED` evidence rows | 1479 |
| `UNPARSED` evidence rows | 0 |
| STP evidence rows | 401 |
| Kizoky evidence rows | 1078 |
| Unique `(class_id, tree, normalized_member_name)` triples | 1620 |
| Expanded member-name instances | 1620 |
| STP unique member identities | 383 |
| Kizoky unique member identities | 1058 |
| Primary Tree unique member identities | 776 |
| Alternate Tree (Kizoky) only identities | 675 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 383 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 50 |
| DB-only struct-member identities | 16 |
| Struct-member declaration locators | 26 |

## 3. Interpretation

- The 1479 raw rows comprise 1479 `PARSED` var statements and 0 `UNPARSED` statements.
- The 1620 expanded member-name instances equal the 1620 unique `(class_id, tree, name)` triples; no duplicate normalized class-level name occurs within a class/tree in this batch.
- The Kizoky tree exposes 675 identities not present in STP; STP exposes 0 not in Kizoky.
- The 24 `KIZOKY_ONLY` classes contribute Kizoky-side evidence only; the 26 `BOTH_TREES` classes contribute both sides; there are 0 `STP_ONLY` classes.
- 50 of 50 classes contribute at least one parsed var statement.
- The 16 DB-only struct-member identities are declared across four classes, with 26 exact declaration locators. They are preserved as `UNRESOLVED_INHERITANCE_HYPOTHESIS`; struct-member flattening does not establish class-level ownership.

## 4. Preserved Parser Limitations

No `UNPARSED` statements occurred in Batch 18. All 1479 statement rows are `PARSED`. No decode failure occurred. The only class-level declaration omitted from the Parser V2.1 scan is `ShellLookAndFeel.NormalTextColor`, which is preserved and attributed as `SOURCE_TREE_ALTERNATIVE_CONFIRMED`; the parser bundles the first var with preceding `#exec`/comment content.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 1479 |
| Expanded member-name instances | 1620 |
| Unique triples | 1620 |
| Unique identities (STP) | 383 |
| Unique identities (Kizoky) | 1058 |
| Primary Tree unique members | 776 |
| Alternate Tree-only members | 675 |
| Cross-tree duplicate identities | 383 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| DB-only struct-member identities | 16 |
| Struct-member declaration locators | 26 |

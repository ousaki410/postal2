# Batch 17 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `409_batch17_struct_member_evidence.csv`, one per Parser V2.1 statement per tree (including `UNPARSED`).
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows (a statement may declare multiple names).
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: parsed class-level names with the same normalized name but different types within a class/tree; 0 in Batch 17.
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 3 for Batch 17.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 468 |
| `PARSED` evidence rows | 465 |
| `UNPARSED` evidence rows | 3 |
| STP evidence rows | 40 |
| Kizoky evidence rows | 428 |
| Unique `(class_id, tree, normalized_member_name)` triples | 485 |
| Expanded member-name instances | 485 |
| STP unique member identities | 39 |
| Kizoky unique member identities | 416 |
| Primary Tree unique member identities | 403 |
| Alternate Tree (Kizoky) only identities | 377 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 39 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 3 |
| Owning class identities with at least one parsed var statement | 50 |
| DB-only struct-member identities | 58 |
| Struct-member declaration locators | 59 |

## 3. Interpretation

- The 468 raw rows comprise 465 `PARSED` var statements and 3 `UNPARSED` statements.
- The 485 expanded member-name instances equal the 485 unique `(class_id, tree, name)` triples; no duplicate normalized class-level name occurs within a class/tree in this batch.
- The Kizoky tree exposes 377 member identities not present in STP; STP exposes 0 not present in Kizoky.
- The 49 `KIZOKY_ONLY` classes contribute Kizoky-side evidence only; the 1 `BOTH_TREES` class contributes both sides; there are 0 `STP_ONLY` classes.
- 50 of 50 classes contribute at least one parsed var statement.
- The 58 DB-only identities are struct members across seven classes, not class-level `var` declarations. They are preserved as `UNRESOLVED_INHERITANCE_HYPOTHESIS` with 59 exact declaration locators.

## 4. Preserved Parser Limitations

`ArcadePawnSpawner` Kizoky `var(PawnSpawner) array< class<Inventory> > InitBaseEquipment;` was not parsed, and `ShellRootWindow` STP/Kizoky `var array<class<ShellMenuCW> > BackStack;` was not parsed. Both are preserved as `UNPARSED` statement rows. No decode failure occurred.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 468 |
| Expanded member-name instances | 485 |
| Unique triples | 485 |
| Unique identities (STP) | 39 |
| Unique identities (Kizoky) | 416 |
| Primary Tree unique members | 403 |
| Alternate Tree-only members | 377 |
| Cross-tree duplicate identities | 39 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 3 |
| DB-only struct-member identities | 58 |
| Struct-member declaration locators | 59 |

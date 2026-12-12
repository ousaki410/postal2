# Batch 21 Struct Member Statistical Closure

## 1. Definitions

- **Raw evidence rows**: rows in `497_batch21_struct_member_evidence.csv`, one per Parser V2.1 statement per tree.
- **Expanded member-name instances**: sum of member names across all `PARSED` statement rows.
- **Unique triples**: distinct `(class_id, tree, normalized_member_name)` combinations.
- **Unique member names per tree**: distinct member names across all classes in that tree.
- **Cross-tree duplicate names**: names appearing in both STP and Kizoky.
- **Same-name/different-type records**: 0 in Batch 21.
- **Non-declaration/excluded records**: `UNPARSED` statement rows without recovered member names; 0.

## 2. Metrics

| Metric | Value |
|---|---:|
| Raw evidence rows | 717 |
| `PARSED` evidence rows | 717 |
| `UNPARSED` evidence rows | 0 |
| STP evidence rows | 355 |
| Kizoky evidence rows | 362 |
| Unique `(class_id, tree, normalized_member_name)` triples | 754 |
| Expanded member-name instances | 754 |
| STP unique member identities | 302 |
| Kizoky unique member identities | 310 |
| Primary Tree unique member identities | 302 |
| Alternate Tree (Kizoky) only identities | 8 |
| STP-only identities | 0 |
| Cross-tree duplicate identities | 302 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| Owning class identities with at least one parsed var statement | 49 |
| DB-only struct-member identities | 0 |
| Struct-member declaration locators | 0 |

## 3. Interpretation

- The 717 raw rows comprise 717 `PARSED` var statements and 0 `UNPARSED` statements.
- The 754 expanded member-name instances equal the 754 unique `(class_id, tree, name)` triples.
- The Kizoky tree exposes 8 member names not present in STP; STP exposes 0 not in Kizoky.
- 49 of 50 classes contribute at least one parsed var statement. `UBrowserBannerAd` contributes none because its first statement follows an `#exec TEXTURE IMPORT` directive; its single property `URL` is confirmed by direct source inspection.
- Batch 21 has 0 DB-only struct-member identities. The 22 DB-only properties are 1 direct class-level declaration (`URL`) and 21 comment-only declarations confirmed in the compiled `UTBrowser.u` package.

## 4. Preserved Parser Limitations

No `UNPARSED` statements occurred in Batch 21. The only zero-statement file is `UBrowserBannerAd.uc`, caused by the `#exec` preamble; this is recorded as a parser limitation, not a decode failure.

## 5. Summary Table

| Metric | Value |
|---|---:|
| Raw evidence rows | 717 |
| Expanded member-name instances | 754 |
| Unique triples | 754 |
| Unique identities (STP) | 302 |
| Unique identities (Kizoky) | 310 |
| Primary Tree unique members | 302 |
| Alternate Tree-only members | 8 |
| Cross-tree duplicate identities | 302 |
| Same-name/different-type records | 0 |
| Non-declaration/excluded records | 0 |
| DB-only struct-member identities | 0 |
| Struct-member declaration locators | 0 |

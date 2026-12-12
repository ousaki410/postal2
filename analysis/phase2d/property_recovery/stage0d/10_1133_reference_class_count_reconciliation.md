# Stage 0D-1F — Reconciliation of the Reported "1,133 Reference Classes"

Date: 2026-11-23
All figures independently computed from the live database (read-only) and the verified index.

---

## 1. Count reconciliation table

| Metric | Actual count | Derivation | Evidence |
|---|---:|---|---|
| STP `.uc` files | **1,508** | sum of index list lengths | `02_reference_index_inventory.csv` |
| Kizoky `.uc` files | **2,324** | sum of index list lengths | `02_reference_index_inventory.csv` |
| Total source-file instances | **3,832** | 1,508 + 2,324 | `02_` |
| Unique basenames (summed per tree) | **3,827** | 1,508 + 2,319 | `02_` |
| Unique basename keys (union) | **2,326** | `len(set(stp) \| set(kiz))` | `04_reference_candidate_universe.csv` |
| Duplicate basename groups within a tree | **5** | groups where len>1 | `02_`, `03_` |
| Unique names matching a V5100 class | **2,292** | union ∩ class names | `04_` |
| Names matching no V5100 class | **34** | union − class names | `04_` |
| Ambiguous V5100 class-name keys (with a ref file) | **5** | names with >1 class | `04_`, `06_` |
| V5100 classes reachable by name | **2,297** | 2,292 unambiguous + 5 ambiguous | `05_` |
| V5100 classes with ≥1 property row | **1,133** | `COUNT(DISTINCT class_id)` | `05_`, `07_` |
| V5100 classes with zero property rows | **1,644** | 2,777 − 1,133 | `05_`, `07_` |
| Classes referenced by property rows | **1,133** | `SELECT COUNT(DISTINCT class_id) FROM properties` | `07_` |
| Total property rows | **10,354** | `SELECT COUNT(*) FROM properties` | `07_`, `08_` |
| **Previously reported "1,133" metric** | **1,133** | `DISTINCT class_id` in `properties` | below |

Every row is reproducible from the listed artifact. 2,292 + 34 = 2,326 ✓.
1,133 + 1,644 = 2,777 ✓.

---

## 2. What 1,133 actually is

**`1,133` is the number of distinct V5100 `class_id` values that appear in the `properties`
table** — i.e. classes that received at least one property row.

```
SELECT COUNT(DISTINCT class_id) FROM properties;   -- 1133
```

It is **not** any of these, which were all candidates in the brief:

| Candidate interpretation | Actual value | Matches 1,133? |
|---|---:|:--:|
| Total reference files discovered | 3,832 | no |
| Unique basename keys after combining trees | 2,326 | no |
| Reference names matching V5100 classes | 2,292 | no |
| Classes selected by the old importer's index | 2,297 | no |
| Classes whose files were actually parsed | ≤ 2,297, unrecorded | no |
| **Classes with ≥1 property row** | **1,133** | **YES** |
| Classes with ≥1 successfully parsed property | 1,133 (all rows are `ok`) | YES |

The last two coincide because `extraction_status` is `'ok'` on **all 10,354 rows** — no partial
or failed extraction was ever recorded. So "classes with a row" and "classes with a
successfully parsed property" are the same set here.

### Verdict: **CONFIRMED**

The figure is **correct**, but it was previously **described** as "1,133 reference classes,"
which is misleading. It is **not** a reference-side count at all — it is a **V5100-side** count
of classes that ended up with property rows. The reference corpus contains **2,326** distinct
class-name keys and **3,832** files; the number of reference *classes* is not 1,133 by any
definition.

The phrase should read: **1,133 V5100 classes have property rows.**

---

## 3. Why the number is smaller than the reference corpus

2,297 V5100 classes are reachable by name, yet only 1,133 have rows. The gap (1,164) is *not*
explained by any single cause, and this stage cannot apportion it — that is Stage 0D-2/0D-3
work. The candidate mechanisms, all established in `01_`:

1. the reference file exists but declares no `var` at all (demonstrated in Stage 0C-2 for 175
   of 183 targets);
2. the old regex silently fails on the declaration (D1 multi-name, D2 glued empty edit-group,
   D3 dotted struct);
3. case-sensitive lookup skips the class entirely (4 known classes);
4. STP shadowing hides Kizoky-only declarations.

Mechanism (1) alone accounts for at least 175 in the Phase 2G cohort, which shows the gap is
not predominantly a bug.

---

## 4. Correction to earlier wording

Earlier stages quoted "1,133 reference classes." That phrasing is **corrected** here: the
correct statement is "1,133 V5100 classes carry property rows." No numerical value changes.

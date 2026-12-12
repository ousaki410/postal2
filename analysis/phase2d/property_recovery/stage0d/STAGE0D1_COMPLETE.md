# STAGE 0D-1 — COMPLETE

**Phase 2D — Full Property Importer Input & Provenance Reconstruction**
Date: 2026-11-23 · Scope: importer inputs, selection logic, DB identity mapping. **No content parsing.**

---

## 1. Actual reference-file counts

| | STP | Kizoky | Combined |
|---|---:|---:|---:|
| `.uc` files | **1,508** | **2,324** | **3,832** |
| Unique basenames | 1,508 | 2,319 | — |
| Duplicate basenames in tree | 0 | **5** | 5 |
| Missing on disk | 0 | 0 | 0 |

The long-quoted **3,827** is the sum of per-tree **unique basenames**. The actual file count is
**3,832** — Kizoky has 5 basenames appearing twice. Both figures are now distinguished and
neither is used as a proxy for the other.

## 2. Unique basename keys

**2,326** in the union of both trees (1,508 + 2,319 − 1,501 shared).

## 3. V5100 classes matching reference keys

**2,292** distinct names match; because 5 of those names are shared by two classes each,
**2,297 V5100 classes** are reachable by name. **34** reference names match no V5100 class and
are inert (the importer iterates the class list, so an unmatched file is never opened).

## 4. Ambiguous V5100 class-name mappings

**35 duplicate-name groups spanning 70 classes.** Five of those names also have reference files:
`DustersDamage`, `MachineGunMuzzleFlash`, `NukeDamage`, `NukeTrail`, `ShotgunMuzzleFlash`.

**Measured impact on the database: zero.** All 35 groups have 0 property rows on every member,
so no property was ever duplicated onto a wrong class. The hazard is real but unrealised.

## 5. DB property rows

**10,354** — independently verified as the exact sum of per-class counts (`07_`), matching the
aggregate row in `08_`. 0 orphans, 0 duplicate `(class_id, property_name)` pairs.

## 6. Classes with property records

**1,133**. Zero-row classes: **1,644**. Total 2,777 ✓.

## 7. Meaning of "1,133"

**CONFIRMED but reworded.** 1,133 = `SELECT COUNT(DISTINCT class_id) FROM properties` — the
number of **V5100 classes carrying property rows**. It is a database-side count, *not* a
reference-side one. Describing it as "1,133 reference classes" was wrong: the reference corpus
has 2,326 keys and 3,832 files. Correct phrasing: *"1,133 V5100 classes have property rows."*

## 8. How STP/Kizoky selection actually works

```python
for ref_root in [STP, Kizoky]:        # order fixed
    for dirpath, dirnames, filenames in os.walk(ref_root):   # UNSORTED
        if basename(dirpath) == "Classes":
            for fn in filenames:
                if fn.endswith(".uc"):
                    index.setdefault(fn[:-3], path)          # FIRST WINS
```

- Key = **bare basename**, no package, no path.
- Value = **one** absolute path. Later candidates silently dropped.
- **STP always shadows Kizoky** (1,501 shared basenames).
- Lookup `ref_index.get(cname)` is **case-sensitive**, so `catinv` never finds `CatInv`.
- Package directories are discarded, so the reference side is **package-blind** even though the
  DB side is keyed `(package_id, class_name)`.

## 9. Order-dependent source selection

**5 keys**, all Kizoky-internal duplicates (`DustersDamage`, `NukeDamage`, `NukeTrail` in
`AWPStuff`+`AWPStuffToo`; `ShotgunMuzzleFlash` in `FX2`+`Inventory`; `Checkpoint` in
`GameTypes`+`MoreGame`). `ShotgunMuzzleFlash` is additionally STP-shadowed. All five produced
**0 property rows**, so no database value depends on the unknowable ordering.

## 10. Classes with unresolved package identity

**0 among property-bearing classes.** For all **1,133** prop-bearing classes the reference
file's package directory equals the V5100 package name — 1,133/1,133 agreement. The 70 classes
in ambiguous name groups all have zero rows, so no package mis-association reached `properties`.

## 11. Property rows without historical source provenance

**All 10,354.** The table has no source column of any kind. What survives is an
**INFERENCE** from control flow:

| Inferred tree | Classes |
|---|---:|
| STP | **774** |
| Kizoky | **359** |
| Unresolved | **0** |

This is `INFERRED`, not `CONFIRMED`: it presumes the index at import time matched today's
index. It yields the **tree only** — never the file, never the line. `raw_declaration` cannot
substitute for provenance because it is **synthesised** (`f"var {type} {name};"`), stripping
edit groups, modifiers and comments.

## 12. Scope for Stage 0D-2

Stage 0D-2 must parse the **2,326 logical keys**' candidate files — concretely **3,832 file
instances** (1,508 STP + 2,324 Kizoky) — using the Stage 0C validated parser, in batches of
50–100 with a checkpoint after each. It should reuse `04_reference_candidate_universe.csv` as the
worklist and `11_importer_selection_reconstruction.csv` for the Model A / Model B split.

Priority order, by evidential value:
1. the **1,133 prop-bearing classes** (774 STP / 359 Kizoky) — directly comparable to existing rows;
2. the **1,164 reachable-but-rowless classes** — to apportion the gap between "no declaration",
   regex failure, and shadowing;
3. the 34 unmatched keys last — they cannot affect the DB.

---

## The seven separate evidence stages

The central discipline of this stage is that these are **not** interchangeable:

| Stage | Question | Status |
|---|---|---|
| 1 | SOURCE FILE EXISTS | **KNOWN** — 3,832 files, 0 missing |
| 2 | IMPORTER INDEX CAN SELECT FILE | **KNOWN** — 2,326 keys, 5 order-dependent |
| 3 | V5100 CLASS ID CAN BE RESOLVED | **KNOWN** — 2,297 classes; 70 in ambiguous groups |
| 4 | PROPERTY DECLARATION EXISTS | **UNKNOWN** — requires Stage 0D-2 |
| 5 | PROPERTY WAS PARSED | **PARTIAL** — 1,133 classes have rows, all `ok` |
| 6 | PROPERTY ROW WAS INSERTED | **KNOWN** — 10,354 rows, 0 orphans |
| 7 | HISTORICAL SOURCE PROVENANCE KNOWN | **NOT RECOVERABLE** from DB; tree-level INFERRED only |

A class being reachable (stage 3) does not prove a declaration exists (stage 4). A row existing
(stage 6) does not prove which file produced it (stage 7). This stage establishes 1, 2, 3, 6 and
bounds 5 and 7; it deliberately leaves 4 open.

---

## Selected findings worth surfacing

**The importer is package-blind on the reference side but package-aware on the database side.**
`class_index` is keyed `(package_id, class_name)` while `ref_index` is keyed bare name. This
mismatch is the structural source of every shadowing and cross-package hazard in this report —
and it is invisible after the fact because provenance is not persisted.

**`schema.sql` does not match the live database.** The live DB carries
`CREATE UNIQUE INDEX idx_properties_unique ON properties(class_id, property_name)`; `schema.sql`
does not. The importer's `ON CONFLICT` clause would fail without it, so the live schema is the
authoritative one. Recorded as a reproducibility hazard.

**The 1,164-class gap is not predominantly a bug.** 2,297 classes are reachable by name but only
1,133 have rows. Stage 0C-2 already showed 175 of 183 targets declare nothing at all, so
"no declaration in source" is a first-order explanation, not an extraction failure. Stage 0D-1
does **not** apportion this gap and deliberately does not guess.

---

## Integrity

20 baselined files re-verified `成功`, including the database, the importer, all supporting
tools, both reference indexes, and all Stage 0A/0B/0C artifacts. `os.walk` was never run over
the reference trees in this stage; **no `.uc` content was read**. The importer was never
imported or executed. Database opened `mode=ro` throughout; zero writes.
**41/41 validation checks PASS.**

**Stopped at Stage 0D-1.** No Stage 0D-2 parsing, no DB patch, no importer modification, no Phase 3.

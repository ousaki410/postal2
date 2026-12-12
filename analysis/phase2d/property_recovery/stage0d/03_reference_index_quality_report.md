# Stage 0D-1B — Reference Index Quality Report

Date: 2026-11-23
Index inspected: `analysis/phase2d/property_recovery/.work/ref_index_verified.json`
sha256 `00cb860f0854c210b584704df6ff636f16623683ec7762ece857d35a2a822edc` (unchanged from Stage 0B)
**Index was not rebuilt.** `.uc` contents were not read — existence checked via `os.path.isfile` only.

---

## 1. Actual JSON structure

Inspected, not assumed:

```
{ "v1407-stp":    { <basename>: [ {"pkg": <pkgdir>, "rel": <relpath>}, ... ] },
  "v1407-kizoky": { <basename>: [ {"pkg": <pkgdir>, "rel": <relpath>}, ... ] } }
```

- Top level: **two keys**, one per tree — trees are already separate, as required.
- Second level: basename (no `.uc`) → **list** of candidate objects.
- Each object retains `pkg` (package directory) and `rel` (full relative path
  `<Pkg>/Classes/<Class>.uc`).
- Lists are **list-valued and retain duplicates** — no lossy collapse.

This structure is **sufficient for this audit**: it preserves every candidate path and the
package directory, which is all Stage 0D-1 needs. No rebuild was required.

---

## 2. Counts

| | STP | Kizoky |
|---|---:|---:|
| File entries | **1,508** | **2,324** |
| Unique basenames | **1,508** | **2,319** |
| Duplicate basenames | **0** | **5** (10 entries) |
| Missing on disk | 0 | 0 |

| Combined | Count |
|---|---:|
| Total file entries | **3,832** |
| Sum of per-tree unique basenames | **3,827** |
| Union of basenames | **2,326** |
| Cross-tree basename collisions | **1,501** |
| STP-only basenames | 7 |
| Kizoky-only basenames | 818 |

### The 3,827 vs 3,832 discrepancy — explained

The previously quoted **3,827 `.uc` file entries across both trees** is the sum of *unique
basenames per tree* (1,508 + 2,319). The actual number of **files** is **3,832**, because
Kizoky has 5 basenames appearing twice (10 entries instead of 5). The 3,827 figure is therefore
correct as "unique basenames", **5 short as "files"**. Both are reported; neither is used
interchangeably below.

---

## 3. Case-mismatch classes

The four previously identified lowercase V5100 names are represented correctly in the index —
but **only under their CamelCase file names**, which is exactly why exact-name lookup misses
them:

| V5100 class_name | Index key present | Resolves to |
|---|---|---|
| `catinv` | **no** (`CatInv` is the key) | `Inventory/Classes/CatInv.uc` |
| `librarybookinv` | **no** (`LibraryBookInv`) | `Inventory/Classes/LibraryBookInv.uc` |
| `medkitinv` | **no** (`MedKitInv`) | `Inventory/Classes/MedKitInv.uc` |
| `paycheckinv` | **no** (`PaycheckInv`) | `Inventory/Classes/PaycheckInv.uc` |

All four files exist in second tree too. The index is not at fault: it faithfully records the
real filenames, and the importer's case-sensitive lookup is what fails.

---

## 4. Duplicate basenames within Kizoky

| Basename | Candidates | STP counterpart | V5100 classes | Property rows |
|---|---|---|---|---|
| `DustersDamage` | `AWPStuff`, `AWPStuffToo` | none | 909, 945 | 0, 0 |
| `NukeDamage` | `AWPStuff`, `AWPStuffToo` | none | 928, 941 | 0, 0 |
| `NukeTrail` | `AWPStuff`, `AWPStuffToo` | none | 911, 952 | 0, 0 |
| `ShotgunMuzzleFlash` | `FX2`, `Inventory` | **yes** (STP wins) | 1830, 2055 | 0, 0 |
| `Checkpoint` | `GameTypes`, `MoreGame` | none | **none** | — |

Every one of these five groups produced **zero** property rows, so the within-tree ambiguity
had **no measurable effect** on the database. `ShotgunMuzzleFlash` is additionally shadowed by
STP, so Kizoky was never even consulted for it.

---

## 5. Package identity recoverability

Recoverable **from the index**: each entry carries `pkg` and `rel`, so the package directory of
any reference file can be read off directly.

Not recoverable **from the database**: `properties` stores no source column, so once a row is
written the package of its origin file is gone.

---

## 6. Verdict

The index is **sound for this stage**: separate trees, full relative paths, list-valued
candidates, duplicates preserved, package directory retained, case-exact.

Its one limitation is inherent, not a defect: it is keyed on **basename**, so it cannot
distinguish package identity, and the *importer* then discards that distinction when it does
`ref_index.get(cname)`. The loss happens in the importer, not the index.

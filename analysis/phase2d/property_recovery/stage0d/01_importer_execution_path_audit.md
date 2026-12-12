# Stage 0D-1A — Importer Execution Path Audit

Date: 2026-11-23
Source inspected: `tools/phase2d/import_properties.py` (182 lines, sha256 `faa64562…`)
Supporting: `tools/phase2d/db.py`, `tools/phase2d/import_classes.py`, `tools/phase2d/build_database.py`, `database/schema.sql`

The importer was **read only**. It was never imported or executed; `build_ref_index()` was not
invoked. All line references are to the files as they exist on disk.

---

## 1. Complete data path

```
REF_ROOT_DIRS (line 19-22)
      ↓  build_ref_index()  line 25-42
   os.walk per root → basename key → setdefault
      ↓
ref_index: {class_basename: absolute_path}       ← ONE path per name, name-keyed
      ↓
class_index: {(package_id, class_name): class_id}  ← line 112-115
      ↓
for (pkg_id, cname), class_id in class_index.items():   ← line 127
   fp = ref_index.get(cname)                            ← line 128  *** bare name only ***
      ↓
   open(fp).read()  → extract_props_from_uc()           ← line 131-137
      ↓
   db.upsert("properties", {...}, unique_cols=["class_id","property_name"])  ← line 143-157
```

---

## 2. The twenty questions, answered from source

### Q1 — Reference source roots

```python
# lines 19-22
REF_ROOT_DIRS = [
    os.path.join(ROOT, "ref/v1407-stp"),
    os.path.join(ROOT, "ref/v1407-kizoky"),
]
```

Exactly **two** roots. `source_sets` also has a row for each (ids 2 and 3), but those are
**unused** for property import — the importer never reads `source_sets`.

### Q2 — Root processing order

List order: **STP first, Kizoky second**. `build_ref_index` iterates `for ref_root in ref_roots`
(line 31) in list order.

### Q3 — How `.uc` files are discovered

`os.walk(ref_root)` (line 35), and a directory is only considered when
`os.path.basename(dirpath) == "Classes"` (line 36). Filenames ending `.uc` (line 37) are taken
with `cls = fn[:-3]` (line 40).

### Q4 — Is `os.walk` used?

**Yes**, at line 35 (index build) and again at line 93 in `find_uc_for_class`. Note
`find_uc_for_class` is **dead code** — it is defined but never called from `main()`.

### Q5 — Are directory names or filenames sorted?

**No.** Neither `dirnames` nor `filenames` is sorted. `os.walk` yields in `os.scandir` order,
which is filesystem-dependent and generally **not** sorted. This is central to the historical
uncertainty in §4.

### Q6 — What is the index key?

`cls = fn[:-3]` — the **bare basename without `.uc`**, e.g. `CatInv`. Not the package, not the
relative path. Package directory information is **discarded**.

### Q7 — What is the index value?

`os.path.join(dirpath, fn)` — the full absolute path to that one file.

### Q8 — Does `setdefault` retain the first candidate?

**Yes.** `index.setdefault(cls, path)` (line 41) inserts only if the key is absent. The first
path encountered wins; all later candidates for the same basename are **silently discarded**.

### Q9 — Can duplicate basenames within STP hide one another?

**Not in this corpus** — STP has 1,508 files and 1,508 unique basenames, **0 duplicates**. The
mechanism exists but has no effect on STP.

### Q10 — Can duplicate basenames within Kizoky hide one another?

**Yes, mechanically.** Kizoky has 2,324 files over 2,319 unique basenames — **5 basenames occur
twice**: `DustersDamage`, `NukeDamage`, `NukeTrail` (each in `AWPStuff` + `AWPStuffToo`),
`ShotgunMuzzleFlash` (`FX2` + `Inventory`), `Checkpoint` (`GameTypes` + `MoreGame`).
`setdefault` keeps whichever the filesystem yielded first.

**Their actual impact on the database is nil**: all five keys have **0 property rows** on every
matching V5100 class (§ `09` and `06_v5100_class_name_collisions.csv`). `Checkpoint` has no
V5100 class at all.

### Q11 — How do STP and Kizoky interact on the same basename?

STP is walked first; when the key already exists, Kizoky's `setdefault` is a no-op. **STP
therefore always shadows Kizoky** for any of the 1,501 shared basenames. Kizoky is consulted
only for keys absent from STP.

### Q12 — Is package identity considered during selection?

**No.** Package directories are discarded at line 40. A file in
`AWPStuff/Classes/X.uc` and one in `AWPStuffToo/Classes/X.uc` produce the identical key `X`.

### Q13 — Is class-name matching case-sensitive?

**Yes.** Python `dict` lookup on `str` is case-sensitive, and there is no normalisation
anywhere. `ref_index.get("catinv")` cannot find `CatInv`. This is why the four lowercase V5100
names (`catinv`, `librarybookinv`, `medkitinv`, `paycheckinv`) were never imported.

### Q14 — How is the V5100 `class_id` selected?

Iteration is over `class_index` built at lines 112-115:

```python
for cid, cname, pkg in db.conn.execute(
        "SELECT class_id, class_name, package_id FROM classes").fetchall():
    class_index[(pkg, cname)] = cid
```

So the **database side is keyed by `(package_id, class_name)`** — package-aware — while the
reference side is keyed by bare name. `class_id` comes from that tuple.

### Q15 — Is the database class mapping unique by `class_name`?

`(package_id, class_name)` is unique in practice. But `class_name` **alone is not**: 35 names
are shared across 70 classes. Because the loop is package-keyed, a shared name causes the
**same reference file to be read twice** and its properties inserted under **both** `class_id`s.

### Q16 — What happens when two V5100 packages contain the same `class_name`?

Both `class_index` entries exist, both resolve to the **same** `ref_index` path, both get the
same parsed properties. Consequences:
- No overwrite — the two `class_id`s are distinct rows in `properties`.
- But the second class silently inherits the **first package's** declarations.

**Measured impact: zero.** All 35 duplicate-name groups have 0 property rows on every member
(verified `06_v5100_class_name_collisions.csv`). The 5 duplicate names that do have reference
files (`DustersDamage`, `MachineGunMuzzleFlash`, `NukeDamage`, `NukeTrail`,
`ShotgunMuzzleFlash`) all have an empty declaration set.

### Q17 — What happens when a reference file has no corresponding V5100 class?

It is simply never read. The loop is driven by `class_index`, so orphan reference files are
inert. **34 basenames** match no V5100 class.

### Q18 — Are properties imported from one source only or merged?

**One source only.** `ref_index` holds a single path per name (§Q8). There is no merge, no
union, and no comparison between trees.

### Q19 — Are duplicate properties skipped, overwritten, or inserted twice?

`db.upsert(..., unique_cols=["class_id","property_name"], update_cols=["property_type",
"property_flags","raw_declaration"])` (lines 143-157). This is `INSERT … ON CONFLICT DO UPDATE`
— a repeated name for the **same** `class_id` **overwrites**. Note `schema.sql` does *not*
declare such a constraint, but the live database carries an explicit
`CREATE UNIQUE INDEX idx_properties_unique ON properties(class_id, property_name)`, so the
constraint holds. Verified: **0 duplicate `(class_id, property_name)` rows**.

Within a single file, `extract_props_from_uc` may emit the same name twice (multi-name lines are
split); the upsert collapses them.

### Q20 — What is actually persisted in `properties`?

```sql
CREATE TABLE properties (
    property_id INTEGER PRIMARY KEY AUTOINCREMENT,
    class_id INTEGER NOT NULL REFERENCES classes(class_id),
    property_name TEXT NOT NULL, property_type TEXT, property_flags TEXT,
    object_index INTEGER, raw_declaration TEXT, extraction_status TEXT DEFAULT 'ok'
);
```

**No `source_set`, no `source_path`, no `source_file`, no `source_tree`, no line number.**
`raw_declaration` is **synthesised**, not copied: `f"var {type} {name};"` (line 152). It is
therefore *not* evidence of the original text — modifiers, edit groups, and adjacent comments
are lost, and a multi-name statement becomes several single-name strings.

---

## 3. Consequences that follow directly from the code

1. **Source tree is derivable, but only from precedence.** For any class whose name exists in
   STP, the file read was the STP one; otherwise the Kizoky one. Measured over the 1,133
   prop-bearing classes: **774 STP, 359 Kizoky, 0 unresolved**.
2. **The exact path is not always derivable.** Where a basename occurs twice inside Kizoky,
   which of the two was read depends on unsorted filesystem order. This affects **5 keys**, none
   of which produced property rows.
3. **A missing property row cannot be attributed.** With no provenance column, an absent row is
   consistent with: no file, no declaration, a regex failure, a case mismatch, or shadowing.
4. **Package information is destroyed on the reference side** and never recorded, so a
   mis-association (Q16) would be invisible after the fact.

---

## 4. Historical vs code-level selection

The code establishes **which tree** would be consulted (precedence) and **which single path**
per tree (the sole candidate). It does **not** establish which path was hit first when a
basename occurs more than once in the same tree, because:

- `os.walk` order is not sorted (Q5);
- the run persisted no path manifest;
- `properties` stores no source column (Q20).

So the honest split is:

| Question | Answerable from source? |
|---|---|
| Which roots, in what order | **Yes** — STP then Kizoky |
| Which key, which value | **Yes** — bare basename → one path |
| `setdefault` first-wins | **Yes** |
| Case sensitivity | **Yes** — exact, no normalisation |
| Which tree for a given class | **Yes**, by precedence, *provided* the name is unique in STP |
| Exact path for a within-tree duplicate | **No** — filesystem order, unrecorded |
| Whether a given row came from STP or Kizoky | Only via the precedence inference, never from the DB |

---

## 5. Line-range index

| Concern | Lines |
|---|---|
| `REF_ROOT_DIRS` | 19-22 |
| `build_ref_index` / `os.walk` / `setdefault` | 25-42 |
| `VAR_RE` | 44-57 |
| `extract_props_from_uc` | 60-88 |
| `find_uc_for_class` (dead code) | 90-97 |
| CLI / `Database` open | 100-110 |
| `class_index` build `(pkg, name) → cid` | 112-115 |
| `ref_index` build call | 119-121 |
| main loop / bare-name lookup | 127-128 |
| file read + parse | 130-137 |
| upsert with conflict target | 143-157 |
| transaction commit | 159 |
| verification / `COUNT(*)` | 161-165 |

---

## 6. Importer is not the only writer

`import_classes.py` lines 91-110 builds its own `class_name → [(class_id, package_id)]`
index and resolves **parents** with a "prefer same package" rule. That is a *different* module
with *different* semantics, and it does not touch `properties`. Recorded so that the
package-aware logic here is not mistaken for evidence that property import was package-aware —
it was not.

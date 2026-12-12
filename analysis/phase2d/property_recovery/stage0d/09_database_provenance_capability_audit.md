# Stage 0D-1E — Database Provenance Capability Audit

Date: 2026-11-23
Database: `database/postal2_reverse.sqlite3`, opened `file:...?mode=ro`. No writes, no
`PRAGMA journal_mode`, no checkpoint, no WAL/SHM deletion.

---

## 1. Live `properties` schema (verified, not assumed)

```sql
CREATE TABLE properties (
    property_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    class_id           INTEGER NOT NULL REFERENCES classes(class_id),
    property_name      TEXT    NOT NULL,
    property_type      TEXT,
    property_flags     TEXT,
    object_index       INTEGER,
    raw_declaration    TEXT,
    extraction_status  TEXT DEFAULT 'ok'
);
CREATE INDEX idx_properties_class_id ON properties(class_id);
CREATE UNIQUE INDEX idx_properties_unique ON properties(class_id, property_name);
```

### Discrepancy found between `schema.sql` and the live database

`database/schema.sql` (sha256 `9968e122…`) declares **neither** `idx_properties_unique` **nor**
any uniqueness on `(class_id, property_name)`. The live database **does** have
`idx_properties_unique`. The importer's `ON CONFLICT(class_id, property_name)` would fail
without that index, so the live schema — not `schema.sql` — reflects what actually ran.

**Verification: 0 duplicate `(class_id, property_name)` pairs.**

---

## 2. Provenance fields present

| Field | Present | Carries source provenance? |
|---|---|---|
| `property_id` | yes | no — surrogate key |
| `class_id` | yes | identifies the **V5100** target class only |
| `property_name` | yes | name only |
| `property_type` | yes | type token only |
| `property_flags` | yes | modifier tokens only |
| `object_index` | yes | **always NULL** in this database |
| `raw_declaration` | yes | **synthesised** by the importer |
| `extraction_status` | yes | always `ok` |

**There is no `source_set`, `source_path`, `source_file`, `source_tree`, or line number.**
The table cannot say which of the two reference trees a row came from, nor which file.

### `raw_declaration` is not evidence of original text

The importer writes it as a *constructed* string:

```python
"raw_declaration": f"var {prop['var_type']} {prop['var_name']};"
```

So every row reads like `var int SomeName;` regardless of what the source actually contained:
edit groups, `travel`/`config` modifiers, `array<...>` arguments outside the type token, and
comments are all lost, and a multi-name statement `var float A, B;` becomes two separate
rows each claiming `var float A;` / `var float B;`. It is a normalisation, not a quotation.

---

## 3. Indirect provenance tables

| Table | Rows | Could it supply provenance? |
|---|---:|---|
| `evidence` | **0** | empty — no |
| `artifacts` | **0** | empty — no |
| `parse_warnings` | **0** | empty — and the importer never writes to it anyway |
| `property_defaults` | **0** | empty — no |
| `source_sets` | 3 | has roots, but **properties never reference `source_set_id`** |

`source_sets` holds the two reference trees (ids 2 and 3) with their roots, but `properties`
has no FK into it and `packages`/`classes` only ever reference `source_set_id = 1`
(`v5100_Linux`). Verified: 50 packages and 2,777 classes, all under source_set 1; **0**
packages/classes under source_sets 2 or 3.

So the reference trees were imported into the *filesystem index*, never into the *database as
entities*. This is the structural reason provenance cannot be reconstructed from the DB.

---

## 4. What *can* still be inferred, and how far to trust it

Even without a provenance column, one inference is sound because it follows from the importer's
control flow alone:

> **If a class name exists in the STP index, the STP file was the one read** (STP is walked
> first and `setdefault` never yields to Kizoky). Otherwise the Kizoky file was read.

Applying this to the 1,133 classes that have property rows:

| Inferred source tree | Classes |
|---|---:|
| STP | **774** |
| Kizoky | **359** |
| Unresolved | **0** |

This is **INFERRED-level evidence**, not CONFIRMED: it is correct only if the index at
import time matched the index we hold today. It gives the **tree**, never the line, and never
resolves a within-tree duplicate.

Additional check: for all 1,133 prop-bearing classes the **reference file's package directory
equals the V5100 package name** (1,133/1,133). So no package mis-association occurred among
classes that actually produced rows.

---

## 5. The five duplicate-basename keys

They are the only case where the tree inference is still insufficient to name the file, because
two files inside one tree share a basename and `os.walk` order is unsorted. Their measured
impact on the database is **zero** — all five groups have 0 property rows on every member.

---

## 6. Verdict

**Historical source provenance is NOT recoverable from the database.** It is partially
recoverable from the importer's control flow plus the surviving index:

| Question | Status |
|---|---|
| Which tree a row came from | **INFERRED**, 1,133/1,133 (774 STP / 359 Kizoky) |
| Which file, for a unique basename in its tree | **INFERRED** with the same caveat |
| Which file, for a within-tree duplicate | **UNKNOWN** (5 keys, 0 rows affected) |
| Which line / statement | **UNRECOVERABLE** — never stored |
| Whether the row text matches the source | **NO** — `raw_declaration` is synthesised |

Any claim stronger than the above would require re-reading the reference files — which is
Stage 0D-2 work and is explicitly out of scope here.

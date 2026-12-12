# Stage 0 — Single-Class Property Provenance Probe

Date: 2026-11-23
Scope: exactly one class. No corpus scan. No extraction. Read-only.

---

## 1. Purpose

The Phase 2G report asserted that 10,354 rows in the Phase 2D `properties`
table are V5100 property declarations, and that 182 Inventory-package classes
have none. Before any recovery work, one bounded experiment asks: **what is a
`properties` row actually derived from?**

---

## 2. B1 — Selected class

Selected: **`ClothesInv`**

| Field | Value |
|---|---|
| `class_id` | 1957 |
| `class_name` | `ClothesInv` |
| `package_id` | `postal2__Inventory__8e8955e7aead` |
| `package_name` | `Inventory` |
| `full_path` | `Inventory.ClothesInv` |

Selection criteria, all satisfied:

1. Has ≥1 row in `properties` — 10 rows.
2. V5100 identity unambiguous — `class_name` occurs exactly once across all
   2,777 classes.
3. Reference resolvable without basename collision — exactly one candidate
   file in each tree.
4. Present in **both** reference trees.
5. Not one of the known case-mismatch classes.

It is an Inventory-package class, so it sits in the same population the
Phase 2G report flagged. Of the 75 Inventory-package classes that have
property rows, 58 met all constraints; `ClothesInv` was chosen because its
declaration block is small enough to verify by hand.

---

## 3. B2 — Importer inspection

File: `tools/phase2d/import_properties.py` (read only, unmodified).

**Extraction function:** `extract_props_from_uc(content)` — a line-oriented
`var` declaration parser driven by module-level `VAR_RE`.

**Source-tree selection** (`build_ref_index`, docstring line 33):

> `Reference layout is <root>/<Package>/Classes/<Class>.uc.`
> `Earlier roots take precedence (v1407-stp before v1407-kizoky).`

Implemented as `index.setdefault(cls, path)` while walking
`REF_ROOT_DIRS = [ref/v1407-stp, ref/v1407-kizoky]` in order.

**Consequences, directly from that code:**

- The index is keyed on the **bare class name** (`fn[:-3]`), not on
  `package + class`.
- `setdefault` means **STP silently wins** any name collision.
- Only **one** reference file is ever consulted per class — the trees are
  never merged, and the second tree is only reached if the name is absent
  from STP.
- **No source provenance is persisted.** The `properties` table has no
  source-set, source-path, or source-file column (verified via
  `PRAGMA table_info`: `property_id, class_id, property_name, property_type,
  property_flags, object_index, raw_declaration, extraction_status`).
- Rows are attached to the **V5100 `class_id`**, which the database holds for
  `source_set_id=1` only.

Therefore every existing `properties` row is a **reference-source
declaration mapped onto a V5100 class identity**, with its originating tree
recorded nowhere.

---

## 4. B3 — Independent source resolution

Using the existing `.work/ref_index.json` (valid, not rebuilt):

| Tree | Resolved path | Candidates |
|---|---|---|
| `v1407-stp` | `ref/v1407-stp/Inventory/Classes/ClothesInv.uc` | 1 |
| `v1407-kizoky` | `ref/v1407-kizoky/Inventory/Classes/ClothesInv.uc` | 1 |

Both trees place the class in package `Inventory`, matching the V5100
`internal_package_name`. Package mapping is unambiguous.

---

## 5. B4 — Declaration comparison

Declarations taken from the body **before** `defaultproperties` only.
Comments stripped before comma-splitting. Inherited members and
`defaultproperties` values are excluded.

### Database (10)

```
BodyMesh  BodySkin  FootTexture  HandsTexture  HeadMesh  HeadSkin
HudSplats  WaitTime  bAllowKeep  bAllowSwap
```

### STP (10 var lines → 10 names)

```
BodyMesh  BodySkin  FootTexture  HandsTexture  HeadMesh  HeadSkin
HudSplats  WaitTime  bAllowKeep  bAllowSwap
```

### Kizoky (15 var lines → 15 names)

```
BodyMesh  BodySkin  Bolton  BoltonRelativeLocation  FootTexture  HandsTexture
HeadMesh  HeadSkin  HudSplats  WaitTime  bAllowKeep  bAllowSwap
bIsCopUniform  xBoltons  xBoltonsRelativeLocation
```

**Parser loss is not zero for Kizoky.** `extract_props_from_uc` recovers 14 of
the 15 names: it drops `Bolton`, whose declaration is
`var P2MoCapPawn.SBoltOn Bolton;` — a **dotted struct type**. `VAR_RE`
requires the type to match `[A-Za-z_][A-Za-z0-9_]*` with no dot, so the line
fails to match and is skipped silently. STP has no such declaration, so STP
loses nothing.

### Set relations

| Relation | Count | Members |
|---|---:|---|
| DB ∩ STP | 10 | all |
| DB − STP | 0 | — |
| STP − DB | 0 | — |
| DB ∩ Kizoky | 10 | all |
| DB − Kizoky | 0 | — |
| Kizoky − DB | 5 | `Bolton`, `BoltonRelativeLocation`, `bIsCopUniform`, `xBoltons`, `xBoltonsRelativeLocation` |

```
DB == STP        True
DB == Kizoky     False
DB ⊆ STP         True
DB ⊆ Kizoky      True
STP == Kizoky    False
```

**The two reference trees differ.** Kizoky declares five members STP does
not: `Bolton`, `BoltonRelativeLocation`, `bIsCopUniform`, `xBoltons`,
`xBoltonsRelativeLocation`. The database contains exactly the STP set and
none of the Kizoky-only members.

**Parser loss for this class is zero on STP and one on Kizoky.**
`extract_props_from_uc` recovers all 10 STP names but only 14 of 15 Kizoky
names, dropping `Bolton` because of its dotted type
`P2MoCapPawn.SBoltOn`. The `VAR_RE` defects observed elsewhere (multi-name
declarations, `var ()name` glued groups) do not occur in this file, but the
**dotted-struct-type defect does**, and it is silent — no warning is
emitted.

---

## 6. Conclusion

**`CONSISTENT_WITH_STP`**

The database property set for `ClothesInv` is byte-identical to the STP
declaration set, and is a strict subset of the Kizoky set, omitting precisely
the four members Kizoky adds. This matches the importer's documented
STP-first `setdefault` precedence.

This is consistent with the rows having been derived from the **v1407-stp
reference source**, and it is evidence **against** three competing
hypotheses:

- against V5100-native origin — the Kizoky-only members are absent, and the
  count tracks a reference file exactly rather than a binary;
- against a merged STP+Kizoky union — the union would be 15, not 10;
- against Kizoky-first precedence — the Kizoky-only members would be present.

It does **not** prove the values came from STP; a source that happens to
match STP exactly is indistinguishable here. Since provenance is not stored,
this conclusion is a reconstruction, not a recorded fact.

---

## 7. Limitations

1. **One class only.** This result must not be generalised to the 10,354
   rows. `ClothesInv` is one of 75 Inventory-package classes with rows, and
   one of 1,133 classes with any rows.
2. **No stored provenance.** The conclusion is inferred from set equality
   plus source-code precedence, not read from a column.
3. **Coverage bias.** The probe selected a class where both trees resolve
   cleanly and the parser loses nothing. Classes with basename collisions,
   case mismatches, or multi-name declarations are not represented and may
   behave differently.
4. **Truth-parser caveat.** My independent truth-parser required stripping
   `//` comments before comma-splitting and had to accept dotted types
   (`P2MoCapPawn.SBoltOn`); earlier versions returned an empty set or missed
   `Bolton` and were discarded. The figures above come from the corrected
   version, cross-checked against `extract_props_from_uc` output.
5. **A fourth silent defect surfaced.** `VAR_RE` cannot match a dotted
   struct type, so `var P2MoCapPawn.SBoltOn Bolton;` is dropped with no
   diagnostic. This is independent of the multi-name and glued-group defects
   noted earlier and adds a fourth failure mode to the parser audit.
5. **Inherited properties excluded.** `OwnedInv`/`Inventory` members are not
   counted on either side, matching the importer, which records only
   directly declared `var`s.

---

## 8. Implications for Stage 1 (not acted on)

- The `properties` table cannot currently answer "what does v5100 declare?"
  It answers "what did one reference `.uc` declare, attached to a v5100
  class."
- Any future recovery must record `source_set`, `source_path`, and
  `source_file` per row, and must handle the STP/Kizoky divergence rather
  than silently preferring STP.
- The 183 `UNCOMPARABLE` classes must be re-audited per tree, since a class
  can be absent in STP, present in Kizoky, or vice versa.

No recovery, no extraction, no database write, no Pilot, no Phase 3 was
performed.

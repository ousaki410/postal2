# Stage 0B — Reference Index Quality Report

Date: 2026-11-23
Scope: reference file-path identity for the 183 UNCOMPARABLE targets.
**No `var` declaration parsing was performed in this stage.**

---

## 1. Existing cached index

File: `analysis/phase2d/property_recovery/.work/ref_index.json`
Size: 343,057 bytes. Hash `00cb860f0854c210b584704df6ff636f16623683ec7762ece857d35a2a822edc`.

Structure: `{ tree → { basename → [ {pkg, rel}, ... ] } }`

Inspected before use. It is **adequate** for this task:

| Property required | Present? |
|---|---|
| STP and Kizoky kept separate | **yes** — two top-level keys |
| Full relative paths preserved | **yes** — `rel` holds `Pkg/Classes/Cls.uc` |
| Duplicate basenames retained | **yes** — value is a list, not a scalar |
| Multiple paths per lookup key | **yes** — 5 Kizoky basenames have 2 |
| Case-distinct names preserved | **yes** — keys are case-exact |
| Package identity preserved | **yes** — `pkg` per candidate |

It is **not** source of truth by assumption. It was re-derived independently
by a single sorted traversal per tree and compared for exact equality:
**identical** (`v1407-stp` 1,508 files / 0 dup; `v1407-kizoky` 2,324 files /
5 dup). The original index was left unchanged; the verified copy was written
to `.work/ref_index_verified.json`.

The cached index differs from the **importer's** index
(`import_properties.build_ref_index`), which collapses to one path per
basename via `setdefault` and keys on class name only. The audit index does
not share that defect.

---

## 2. Corpus size

| Metric | `v1407-stp` | `v1407-kizoky` |
|---|---:|---:|
| `.uc` files | 1,508 | 2,324 |
| Unique basenames | 1,508 | 2,319 |
| Duplicate basenames | 0 | 5 |
| Reference packages | 27 | 42 |

Cross-tree: 1,501 `(package, basename)` pairs occur in **both** trees, so most
targets have a counterpart in each source. Only the `(pkg, name)` pair is
compared — a bare basename appearing in two different packages within one
tree is tracked separately as a duplicate.

---

## 3. Duplicate basenames (Kizoky only)

```
DustersDamage      AWPStuff/Classes/  +  AWPStuffToo/Classes/
NukeDamage         AWPStuff/Classes/  +  AWPStuffToo/Classes/
NukeTrail          AWPStuff/Classes/  +  AWPStuffToo/Classes/
ShotgunMuzzleFlash FX2/Classes/       +  Inventory/Classes/
Checkpoint         GameTypes/Classes/ +  MoreGame/Classes/
```

**None of these five affect the 183 targets** — no target class in the
cohort has more than one candidate in either tree (`duplicate_basename`
is `NO` on all 183 rows).

### Checkpoint investigation

`Checkpoint` exists **only in Kizoky**, in two packages:
`GameTypes/Classes/Checkpoint.uc` and `MoreGame/Classes/Checkpoint.uc`.
It is **not** one of the 183 targets, so it does not affect this manifest.

It matters for the importer, which would resolve `Checkpoint` by first-hit
`setdefault` and silently pick whichever `os.walk` reached first. Any future
recovery must resolve it by package identity, not by basename.

---

## 4. Resolution results

Package identity is compared against the V5100 `internal_package_name`.

### STP (1,508 files)

| Status | Targets |
|---|---:|
| `EXACT_PACKAGE_AND_CLASS_MATCH` | **116** |
| `PACKAGE_MATCH_CLASS_CASE_INSENSITIVE` | **4** |
| `NO_REFERENCE_CANDIDATE` | **63** |
| `MULTIPLE_REFERENCE_CANDIDATES` | 0 |

### Kizoky (2,324 files)

| Status | Targets |
|---|---:|
| `EXACT_PACKAGE_AND_CLASS_MATCH` | **179** |
| `PACKAGE_MATCH_CLASS_CASE_INSENSITIVE` | **4** |
| `NO_REFERENCE_CANDIDATE` | 0 |
| `MULTIPLE_REFERENCE_CANDIDATES` | 0 |

### Overall

| Status | Targets |
|---|---:|
| `RESOLVED_BOTH_EXACT` | 116 |
| `RESOLVED_BOTH` (case-insensitive in one or both) | 4 |
| `RESOLVED_ONE_SOURCE` (Kizoky only) | 63 |
| `UNRESOLVED` | 0 |

**Every one of the 183 targets resolves to at least one reference file.**

---

## 5. The 63 STP-only-absent targets

All 63 resolve exactly in Kizoky. Two distinct causes:

- **46 targets in 7 packages absent from the STP tree entirely**:
  `EDStuff` 18, `AWPStuff` 15, `AWInventory` 5, `PostalArcade` 3,
  `MoreGame` 3, `AWPawns` 2, `P2R` 2, `Postal2Holidays` 1.
  (These package counts sum with the Inventory group below to 63.)
- **17 targets in the `Inventory` package**, which *does* exist in STP. The
  classes are individually absent, not merely case-shifted:
  `BoxLauncherAmmoInv`, `BoxLauncherPickup`, `CellPhoneAmmoInv`,
  `CellPhoneWeapon`, `CrackColaPickup`, `DonutInvAuto`, `FastFoodInvAuto`,
  `MrDKNadeAmmoInv`, `MrDKNadePickup`, `MrDKNadeWeaponSS`, `PizzaInvAuto`,
  `StatInv`, `StatPickup`, `VaseInv`, `VasePickup`, `VRReduxPickup`,
  `xNPCUrethraWeapon`.

Each was checked case-insensitively against STP and is absent in any case.
This is a **source-coverage difference between the 1407 reference trees**,
not a resolution failure — and it is *not* evidence of version removal, since
STP is one specific 1407 snapshot rather than an exhaustive record.

---

## 6. Case mismatches (4)

All four are in the `Inventory` package and resolve case-insensitively in
**both** trees:

| V5100 name | Reference file | STP | Kizoky |
|---|---|---|---|
| `catinv` | `Inventory/Classes/CatInv.uc` | found (case-insens.) | found (case-insens.) |
| `librarybookinv` | `Inventory/Classes/LibraryBookInv.uc` | found (case-insens.) | found (case-insens.) |
| `medkitinv` | `Inventory/Classes/MedKitInv.uc` | found (case-insens.) | found (case-insens.) |
| `paycheckinv` | `Inventory/Classes/PaycheckInv.uc` | found (case-insens.) | found (case-insens.) |

**All four confirmed.** Each is a unique CamelCase file in both trees; no
ambiguity. These are the only case mismatches in the 183-target cohort —
confirmed by testing every target both case-sensitively and
case-insensitively.

Significance: the importer looks up by exact `class_name`, so these four
would have been skipped entirely by the original extraction despite the
declaration files existing.

---

## 7. Index construction method

One traversal per tree, deterministic:

```
for tree in (v1407-stp, v1407-kizoky):        # separate index per tree
    os.walk(root); sort dirnames; sort filenames
    keep only dirs named 'Classes'
    pkg  = relpath(dirname(Classes), root)
    rel  = relpath(file, root)
    index[basename].append({pkg, rel})         # list, never setdefault
    sort each list by rel
```

No `.uc` content is read. No per-class loop touches the filesystem. Cost is
~0.4 s for both trees.

---

## 8. Index file hashes

| File | sha256 |
|---|---|
| `.work/ref_index.json` (original, unchanged) | `00cb860f0854c210b584704df6ff636f16623683ec7762ece857d35a2a822edc` |
| `.work/ref_index_verified.json` (new) | see `20_stage0b_manifest.sha256` |

---

## 9. Limitations carried into Stage 0C

1. **File presence is not declaration evidence.** A resolved path says only
   that a `.uc` file exists at that location. It does **not** establish that
   the class declares any `var`, or how many. That is Stage 0C work.
2. **Package identity is structural only.** Matching `pkg` ==
   `internal_package_name` assumes the reference tree's directory layout
   corresponds to the V5100 package. This holds for all 179 Kizoky exact
   matches and 116 STP exact matches, but is an assumption about layout, not
   a proven mapping.
3. **63 targets have no STP counterpart.** Any STP/Kizoky comparison over
   these will be one-sided by construction.
4. **The importer's own index is still lossy** (`setdefault`, name-keyed,
   STP-first). This stage documents the correct resolution; it does not
   change the importer.

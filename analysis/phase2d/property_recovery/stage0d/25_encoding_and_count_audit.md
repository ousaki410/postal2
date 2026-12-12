# Stage 0D-2A — Encoding and Count Consistency Audit

Date: 2026-11-23
Scope: the **18** reported non-UTF-8 candidate files, plus reconciliation of the contradictory
count statements in the aborted Batch 01 analysis. No corpus-wide property statistics were
computed.

---

## 1. Encoding findings

### 1.1 Method

Every file in the verified index was inspected by **byte signature** (first 2–3 bytes and the
density of NUL bytes in the first 400 bytes). Exactly 18 files are not UTF-8. For each, the file
was decoded with its declared encoding and the class declaration re-located.

### 1.2 Result — all 18 are UTF-16 with a BOM

| Encoding | BOM | Files |
|---|---|---:|
| UTF-16LE | `FF FE` | **16** |
| UTF-16BE | `FE FF` | **2** |
| UTF-16 without BOM | — | 0 |
| Other non-UTF-8 | — | 0 |

No file is Latin-1, CP-1252 or any other single-byte encoding. Every one is UTF-16 with a BOM.

| # | Tree | Relative path | Encoding |
|---|---|---|---:|
| 1 | kizoky | `AWPStuff/Classes/ACTION_ClientMessage.uc` | UTF-16LE |
| 2 | kizoky | `AWPStuff/Classes/ACTION_GiveInventoryToPlayer.uc` | UTF-16LE |
| 3 | kizoky | `AWPStuff/Classes/ACTION_KillPlayer.uc` | UTF-16LE |
| 4 | kizoky | `AWPStuff/Classes/ACTION_TakeInventoryFromPlayer.uc` | UTF-16LE |
| 5 | kizoky | `AWPStuff/Classes/ACTION_WaitForValidGameInfo.uc` | UTF-16LE |
| 6 | kizoky | `AWPStuff/Classes/AW7WeaponAttachment.uc` | UTF-16LE |
| 7 | kizoky | `AWPStuff/Classes/AttachLight.uc` | UTF-16LE |
| 8 | kizoky | `AWPStuff/Classes/BaseballBatPickup.uc` | UTF-16LE |
| 9 | kizoky | `AWPStuffToo/Classes/DoorDestroyedMarker.uc` | UTF-16LE |
| 10 | kizoky | `AWPStuffToo/Classes/DynamicFireStarterRingSmall.uc` | UTF-16LE |
| 11 | kizoky | `AWPStuffToo/Classes/PitchforkDamage.uc` | UTF-16LE |
| 12 | kizoky | `AWPawns/Classes/RandoPawnSpawner.uc` | UTF-16LE |
| 13 | kizoky | `BaseFX/Classes/MinigunDamage.uc` | UTF-16LE |
| 14 | kizoky | `BaseFX/Classes/SuperShotgunBodyDamage.uc` | UTF-16LE |
| 15 | kizoky | `BaseFX/Classes/SuperShotgunDamage.uc` | UTF-16LE |
| 16 | kizoky | `FPSGame/Classes/ACTION_TakeInventory.uc` | UTF-16LE |
| 17 | kizoky | `Postal2Game/Classes/P2HUD.uc` | UTF-16**BE** |
| 18 | kizoky | `Shell/Classes/MenuAudio.uc` | UTF-16**BE** |

**All 18 are Kizoky files.** No STP file is non-UTF-8.

### 1.3 Does a readable class declaration survive correct decoding?

| Outcome after decoding with the detected encoding | Files |
|---|---:|
| Class declaration recovered | 11 |
| Class declaration still not matched by basename | 7 |

The 7 that remain unmatched are a **separate, independent** problem: the file's declared class
name differs from its basename, or the declaration is genuinely absent. They are not an encoding
failure.

Examples of the 11 that decode cleanly:

| File | Declared class | `var` lines |
|---|---|---:|
| `P2HUD.uc` | `P2HUD` | 157 |
| `MenuAudio.uc` | `MenuAudio` | 53 |
| `AW7WeaponAttachment.uc` | `AW7WeaponAttachment` | 2 |
| `ACTION_TakeInventory.uc` | `ACTION_TakeInventory` | 1 |

So **the content is fully recoverable**; only the reader's assumption is wrong.

### 1.4 Does the original importer share the wrong assumption?

**Yes.** `import_properties.py` reads every file with a bare `open(fp, errors="replace")`:

```python
with open(fp, errors="replace") as fh:
    uc_content = fh.read()
```

On a UTF-16 file this yields NUL-interleaved mojibake. Demonstrated on the real file:

```
first 60 chars -> '��\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/\x00/'
extract_props_from_uc(...) -> 0 props
```

The old importer recovers **zero** properties from these 18 files. The new parser has the same
`encoding="utf-8", errors="replace"` behaviour and therefore also recovers zero.

### 1.5 Consequence for the database

Because lookup is basename-keyed and STP precedes Kizoky, the impact depends on whether an STP
copy exists:

| Basename | STP copy | Kizoky copy | DB rows | Explanation |
|---|---|---:|---:|---|
| `P2HUD` | **UTF-8** | UTF-16BE | **87** | STP selected first; its 89 parsed names collapse to 87 unique rows via upsert |
| `MenuAudio` | **UTF-8** | UTF-16BE | **35** | STP selected first; 35 parsed names → 35 rows |
| the other 16 | **absent** | UTF-16 | **0** | Kizoky-only *and* unreadable → nothing extracted |

This is a **clean, fully-explained split**, and it validates the Stage 0D-1 selection model:
the two files with rows are exactly the two that have a readable STP twin; the sixteen with no
rows are exactly the sixteen that are Kizoky-only and UTF-16.

Note the `P2HUD` 89-vs-87 gap: the old parser extracts 89 names from the STP file but only 87
rows exist. That is duplicate-name collapse under `UNIQUE(class_id, property_name)`, **not** a
parsing loss — a pre-existing behaviour, out of scope here.

**The encoding defect is real but confined to 18 files, 16 of which are also shadowing-free
Kizoky-only, so their net DB effect is zero rows either way.** Fixing the encoding would not
change the current database for those 16; it would only matter for future re-extraction.

---

## 2. Count reconciliation

The aborted analysis left four statements that cannot all be true:

| # | Statement | Verdict |
|---|---|---|
| S1 | "71 of 74 files truncated" | **TRUE** |
| S2 | "18 files reported as NO_CLASS_DECL" | **TRUE, but a different population** |
| S3 | "none of the 74 selected files were among the 18" | **TRUE** |
| S4 | "all 74 are among the 71 truncated files" | **FALSE** |

### 2.1 Measured values

| Quantity | Measured | Population |
|---|---:|---|
| Unique source files on the Batch 01 worklist | **74** | Batch 01 |
| Batch 01 files whose parse is truncated by the boundary defect | **71** | Batch 01 |
| Batch 01 files *not* truncated | **3** | Batch 01 |
| Corpus files with no class declaration under UTF-8 | **18** | **whole corpus** |
| Corpus files with a UTF-16 BOM | **18** | **whole corpus** |
| Overlap: Batch 01 ∩ the 18 | **0** | — |

The three non-truncated Batch 01 files are:

- `kizoky/BaseFX/Classes/CigaretteSmoke.uc` (boundary 2,256 > defaultproperties 619)
- `kizoky/Fire/Classes/FractalTexture.uc` (623 > 603)
- `stp/Fire/Classes/FractalTexture.uc` (623 > 603)

In these, the first inner brace happens to fall *after* `defaultproperties`, so
`min(dp, body_end)` correctly selects `dp` and nothing is truncated.

### 2.2 Resolution

The four statements conflate **two disjoint populations**:

- **S1 and S4** describe the 74-file Batch 01 worklist. S1 is correct; **S4 is arithmetically
  false** — 71 ≠ 74. Three files are genuinely untruncated, and they are named above.
- **S2** describes the **entire 3,832-file corpus**, not Batch 01. The set of "no class
  declaration" files is *exactly* the set of UTF-16 files (18/18, set equality verified both
  directions). That is a causal identity, not a coincidence: a UTF-16 file decoded as UTF-8
  cannot match `\bclass\b`.
- **S3** is correct, and is the reason S1/S2 were mistakenly combined: because the two
  populations are disjoint, the 18 encoding failures never appear in the 74-file batch, and the
  71 truncations never appear in the 18.

So there is **no contradiction once the populations are separated**. The only genuinely wrong
statement is **S4** ("all 74 truncated"), which should read **"71 of 74 truncated; 3 are not"**.

### 2.3 Secondary check — is truncation the same as loss?

No, and conflating them is the more dangerous error.

| | Files | Meaning |
|---|---:|---|
| Truncated | 71 | `body_end < defaultproperties` |
| **Lost ≥1 declaration** | **17** | cached names ⊊ full-scope truth |
| Truncated but lost nothing | 54 | all declarations precede the first inner block |
| Not truncated, lost nothing | 3 | boundary falls after `defaultproperties` |

`CashierController.uc` is the clean example: truncated by 69 KB, loses **zero** declarations.
Reporting "71 files affected" as a data-loss figure would overstate the damage by a factor of
four. The correct loss figure is **17 files, 584 property names**.

---

## 3. Summary

| Question | Answer |
|---|---|
| Encoding of the 18 candidates | **16 × UTF-16LE + 2 × UTF-16BE**, all with BOM |
| Any STP file affected? | **No** — all 18 are Kizoky |
| Content recoverable with correct decoding? | **Yes**, 11/18 yield a matching class declaration |
| Old importer shares the wrong assumption? | **Yes** — `open(fp, errors="replace")`, 0 props on UTF-16 |
| New parser shares it? | **Yes** — `encoding="utf-8", errors="replace"` |
| DB effect | 16 Kizoky-only files → 0 rows (unchanged either way); `P2HUD`/`MenuAudio` served by readable STP twins |
| "71 of 74 truncated" | **TRUE** |
| "18 NO_CLASS_DECL" | **TRUE**, but corpus-wide, disjoint from the 74 |
| "None of the 74 among the 18" | **TRUE** |
| "All 74 are among the 71" | **FALSE** — 3 files are untruncated |

---

## 4. Integrity

- No `.uc` file was written, moved or re-encoded. Files were opened `'rb'` for signature checks
  and decoded in memory only.
- `pilot_var_parser.py` sha256 `06d4b795…` — unchanged.
- `import_properties.py` sha256 `faa64562…` — unchanged (read, never imported or executed; its
  `extract_props_from_uc` was called in-process on already-read text, with no database handle).
- Database sha256 `a2180db5…` — unchanged, opened `mode=ro`.

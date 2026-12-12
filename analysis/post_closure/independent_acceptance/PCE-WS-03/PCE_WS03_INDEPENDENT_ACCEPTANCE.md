# PCE-WS-03 — Independent Acceptance Audit

**Project:** POSTAL 2 v5100 Reverse Engineering  
**Program:** Post-Closure Research  
**Audit target:** `analysis/post_closure/native_inventory_transfer/PCE-WS-03/` (9 frozen originals; read-only; not modified)  
**Audit output root:** `analysis/post_closure/independent_acceptance/PCE-WS-03/`  
**Audit baseline:** `f32056f118f5685fca3450a4f96d9e80a03ac3b3` (tree `a5d5195854274aa2a98511808d60d309844f4451`)  
**Re-audit predecessor:** `833218060eac216014abd31ff0b8dcf0096da5cb`  
**Audit date:** 2026-12-12  
**Mode:** Independent, read-only, evidence-first. PCE-WS-03's own 25-row validation ledger is not accepted as independent evidence. No game execution, `.usa` access, runtime/network testing, dynamic injection, fresh UELib extraction, parser/importer modification, global CFG reconstruction, or whole-ELF disassembly dump was performed.

**Overall audit status:** `PARTIAL`  
**Target completion status retained:** `MECHANISM_PARTIAL`  
**GUR-061 retained:** `OPEN_BLOCKED_BY_NATIVE` / disposition `PRESERVED` / notes `Not reconstructed`  
**New FAILs:** `0`

---

## 1. Overall result

PCE-WS-03 is accepted as a correctly bounded, internally well-formed `MECHANISM_PARTIAL` work package.

- Artifact integrity: **PASS** — exactly 9 target files; `MANIFEST.sha256` covers the first 8 and excludes itself; 8/8 manifest hashes verify.
- Source-hash provenance: **PASS** — 22 distinct source files, 99 SHA-256 entries and 99 Git blob SHA-1 entries; 22/22 local SHA-256, 22/22 Git blob SHA-1, and 22/22 GitHub raw/Contents API checks match at the audited commit.
- F-01..F-04 / F-02b: **accepted** — the branch polarity is correct, the hash columns are complete and reproducible, DEP/DISP counts reconcile, token 272 is bounded, and the six disputed re-audit hash prefixes are not reproducible from either audited commit.
- Mechanism acceptance: **PARTIAL** — the work package correctly stops short of claiming an end-to-end, pointer-identical, conserved native inventory transfer. The remaining gaps are explicit, not hidden.
- Governance: **PASS** — 4/4 protected baselines match; the 89-entry register, GUR-061 row, Phase 3 closure, WP01–WP04 statuses, and PCE-WS-01/PCE-WS-02 seals are unchanged.

`PARTIAL` here does **not** mean the delivery is malformed or that the package failed its evidence checks. It means the underlying mechanism question remains only partially reconstructed, so the independent acceptance cannot be upgraded to a full mechanism acceptance.

---

## 2. Audit method and fixed baseline

The audit was performed against commit `f32056f` and verified that the remote `main` pointed to the same commit before the audit. The target directory was treated as read-only throughout. The audit independently:

1. Re-listed and re-hashed all 9 target files and checked `MANIFEST.sha256` with `sha256sum -c` (8/8).
2. Re-hashed every `source_locator` file recorded in `01`–`05`, recomputed Git blob SHA-1 with `git hash-object`, and compared with GitHub raw content and the GitHub Contents API.
3. Re-read the relevant decompiled `.uc` and reference source files, including `AddInventory`, `DeleteInventory`, `CheckToTransferPlayerInventory`, `SendPlayerTo`, `SendPlayerToJail`, `PostTravel`, `ConvertToNewGameState`, `TravelPostAccept`, `PickupFunction`, `ConsolidateItems`, `TakeInventoryFromPlayer`, `AddInStartingInventory`, `Actor.uc`, `Pawn.uc`, `Inventory.uc`, `P2Pawn.uc`, `GameState.uc`, and `P2GameInfoSingle.uc`.
4. Reconstructed the DEP and DISP counts directly from the CSV rows rather than trusting the summary prose.
5. Rechecked protected baselines, the 89-entry register, the GUR-061 row, Phase 3 closure metadata, and the PCE-WS-01/PCE-WS-02 seals.

The target's own 25 validation rows were reproduced as audit evidence, but were not treated as independent proof of mechanism correctness.

---

## 3. Independent re-audit of F-01..F-04 and F-02b

| Finding | Independent result | Basis |
|---|---|---|
| F-01 — `bTakePlayerInventory` polarity | **PASS** | `CheckToTransferPlayerInventory.uc:32-121` shows `if(!TheGameState.bTakePlayerInventory)` destroys transfer-only pickups; the `else` (true) branch writes matching inventory into persistent pickups, detaches/deletes it from the pawn, optionally destroys the pickup, and resets the flag. `SendPlayerToJail.uc:26` sets the flag true. |
| F-02 — missing/mispaired hash columns | **PASS** | `01`–`05` all carry `source_hash`; DEP-009 now pairs AddInventory, DeleteInventory, and PostTravel correctly; every cell uses `path=sha256:<hash>`. |
| F-02b — six disputed GitHub hashes | **PASS** | 22/22 recorded SHA-256 values match raw GitHub at `f32056f` and `83321806`; 22/22 Git blob SHA-1 values match `git hash-object` and the GitHub Contents API. The six re-audit prefixes are not reproducible from either commit, so retaining the canonical values was correct. |
| F-03 — DEP/DISP summary counts | **PASS** | DEP primary: `CALLBACK_ONLY(2)` / `UNRESOLVED_RELATION(3)`; all-tag: `CALLBACK_ONLY(3)` / `UNRESOLVED_RELATION(3)`. DISP: `CONFIRMED(4)` / `PARTIALLY_CONFIRMED(3)` / `NOT_VERIFIABLE(2)` / `UNRESOLVED(0)`. |
| F-04 — `__NFUN_272__` token boundary | **PASS** | `Actor.uc:809` declares `native(272) final function SetOwner`; `P2Pawn.uc:3205/3435` uses SetOwner. The v5100 token correspondence is `PARTIALLY_CONFIRMED`, and ELF registration/address is `NOT_VERIFIABLE`; no new native mapping is asserted. |
| Latent CSV well-formedness defect | **PASS** | All 7 target CSVs parse with a uniform column count; no column drift remains. |

No F-01..F-04 claim was accepted merely because the target said so; each was checked against the source anchors or recomputed from the rows.

---

## 4. Hash provenance and the six disputed values

The target records 22 distinct source files across `01`–`05`. Independent recomputation found:

- **22/22 SHA-256** values equal the local working-tree file hashes.
- **22/22 Git blob SHA-1** values equal `git hash-object` output.
- **22/22 GitHub Contents API `sha`** values equal the recorded Git blob SHA-1.
- **22/22 raw GitHub SHA-256** values at commit `f32056f` match.
- **22/22 raw GitHub SHA-256** values at commit `83321806` also match, because the referenced source files did not change between those commits.
- The 99 `source_hash` entries and 99 `source_git_blob_sha1` entries are path-paired and one-to-one.

### 4.1 Six disputed files

| File | Recorded SHA-256 (prefix) | Re-audit claimed prefix | Independent raw value at `f32056f` and `83321806` | Result |
|---|---|---|---|---|
| `P2PowerupInv/PickupFunction.uc` | `49281eaf...` | `66f84286` | `49281eaf...` | Re-audit prefix not reproducible |
| `OwnedInv/ConsolidateItems.uc` | `0f6a09ad...` | `cdf8390d` | `0f6a09ad...` | Re-audit prefix not reproducible |
| `P2GameInfoSingle/SendPlayerToJail.uc` | `7ec12468...` | `d41e53d7` | `7ec12468...` | Re-audit prefix not reproducible |
| `ref/.../GameState.uc` | `c2edac2e...` | `75a18fa0` | `c2edac2e...` | Re-audit prefix not reproducible |
| `P2Player/TravelPostAccept.uc` | `f6cbbcee...` | `61535ee0` | `f6cbbcee...` | Re-audit prefix not reproducible |
| `P2GameInfoSingle/ConvertToNewGameState.uc` | `58d46222...` | `bceae353` | `58d46222...` | Re-audit prefix not reproducible |

The audit did not find those six prefixes in the main repository, the submodule, the audited commit trees, the raw GitHub content, or the GitHub Contents API. No recorded hash was changed to an unreproducible value. If the re-audit side still obtains different values, the required evidence is its exact clone directory, commit, hashing command, and file bytes; under the current audited commits, the recorded values are the reproducible ones.

### 4.2 Verification commands

```bash
# Main-repository source file
curl -fsSL https://raw.githubusercontent.com/ousaki410/postal2/f32056f118f5685fca3450a4f96d9e80a03ac3b3/<path> | sha256sum
git hash-object <path>

# Submodule source file (fixed submodule commit)
curl -fsSL https://raw.githubusercontent.com/Kizoky/p2unrealscript/de4a8811092c78dc217d26be1081c7aa4085e2b0/<submodule-relative-path> | sha256sum
git -C ref/v1407-kizoky hash-object <submodule-relative-path>
```

The first command corresponds to `path=sha256:<hash>`; the second corresponds to `path=git-blob-sha1:<sha1>`. The GitHub Contents API `sha` field matches the second command.

---

## 5. Ownership, callsites, and lifecycle

### 5.1 Ownership model

All 10 ownership/boundary rows were re-read:

- `OWN-001` Owner pointer: source-level `CONFIRMED`; token 272 and ELF boundary explicitly bounded.
- `OWN-002` Inventory chain membership: `CONFIRMED`.
- `OWN-003/004/006` Controller/Pawn/Inventory relationships: `CONFIRMED` from reference `Pawn.uc`.
- `OWN-005` GameState carrier: carrier mechanism `CONFIRMED`; pointer identity across travel `NOT_VERIFIABLE`.
- `OWN-007` Instigator: `CONFIRMED`.
- `OWN-008` LegalOwner: `CONFIRMED`.
- `OWN-009` PickupClass: `CONFIRMED` as a class reference, not an owner pointer.
- `OWN-010` `__NFUN_272__` boundary: `PARTIALLY_CONFIRMED`; source semantics confirmed, v5100 token correspondence partial, ELF registration/address `NOT_VERIFIABLE`.

The target's separation of actual owner pointer, chain membership, instigator, legal owner, carrier, spawn class, and native token boundary is consistent with the sources. No relationship was collapsed into a generic “ownership” claim.

### 5.2 Transfer callsites

All 14 callsites (`CS-001`..`CS-014`) were located at the claimed source functions. Every row is a script-level UnrealScript callsite; no native ELF address is claimed. The branch semantics in `CS-006` are correct, and the pre-travel `SendPlayerTo` path in `CS-007` is correctly separated from destination-level takeover. `CS-009` is correctly classified as permanent destruction rather than transfer.

### 5.3 Lifecycle and travel dependencies

The 8 lifecycle stages (`ST-001`..`ST-008`) are source-backed and no missing stage is invented. The 9 travel dependencies (`DEP-001`..`DEP-009`) reconcile:

- `DEP-001` GameState carrier: `CONFIRMED` as a reference transfer; pointer identity not proven.
- `DEP-002` pre-travel re-acquisition: `CONFIRMED`; `SpawnCopy` creates a new instance.
- `DEP-003` flag reconciliation: `PARTIALLY_CONFIRMED`; polarity and base-game jail trigger confirmed, other set paths bounded.
- `DEP-004` starting-inventory reconstruction: `CONFIRMED`; rebuild, not continuity.
- `DEP-005` permanent removal: `CONFIRMED`; `Destroy()`.
- `DEP-006` LegalOwner rebind: `CONFIRMED`; tag-target dependent.
- `DEP-007/008` callbacks: `CONFIRMED` as callbacks only, not as transfer completion.
- `DEP-009` cross-travel membership: `NOT_VERIFIABLE`.

The target's statement that Travel callbacks and the GameState carrier do not prove cross-travel pointer identity is independently supported.

---

## 6. GUR-061 disposition

The nine disposition layers recompute exactly to:

`CONFIRMED(4) / PARTIALLY_CONFIRMED(3) / NOT_VERIFIABLE(2) / UNRESOLVED(0)`

| Layer | Result | Independent boundary |
|---|---|---|
| Inventory ownership | `PARTIALLY_CONFIRMED` | source-level relationships confirmed; cross-level pointer identity open |
| Transfer callsite identity | `CONFIRMED` | 14/14 script callsites located; no native address |
| Transfer operation | `PARTIALLY_CONFIRMED` | per-path operations confirmed; no single end-to-end atomic transfer |
| Owner reassignment | `CONFIRMED` | source-level SetOwner chokepoint; token/ELF boundary retained |
| Destination membership | `CONFIRMED` | chain insertion and local duplicate guard verified |
| Travel interaction | `PARTIALLY_CONFIRMED` | carrier, re-acquisition, jail polarity confirmed; other set paths bounded |
| Pointer identity | `NOT_VERIFIABLE` | re-find by class and new instances; no identical-pointer survival |
| Inventory conservation | `NOT_VERIFIABLE` | no global money/ammo/membership invariant |
| Failure/duplication | `CONFIRMED` | local duplicate guard and consolidation; no global atomicity |

The workstream result remains `MECHANISM_PARTIAL`. GUR-061 remains `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed`. No register, closure, or work-package status was edited.

---

## 7. Validation reproduction

All 25 target validation rows were independently checked or bounded:

- **23 PASS**
- **2 NOT_VERIFIABLE** (`VAL-007` script-only instruction addresses; `VAL-015` global conservation)
- **0 FAIL**
- **0 reconciliation discrepancies**

The target's summary (`PASS(23) / NOT_VERIFIABLE(2) / FAIL(0)`) is therefore reproduced. The two `NOT_VERIFIABLE` rows are correctly retained rather than converted into PASS. The CSV structure, manifest, source hashes, DEP/DISP counts, and protected baselines all reconcile.

---

## 8. Protected baselines and governance

| Protected baseline | Observed result |
|---|---|
| Database `database/postal2_reverse.sqlite3` | `a2180db5...` MATCH |
| ELF `game/POSTAL 2/System/postal2-bin` | `324c3916...` MATCH |
| Parser V2.1 `.../12_pilot_var_parser_v2_1.py` | `4246ec91...` MATCH |
| WP03 disassembly `/tmp/opencode/postal2_disasm.txt` | `97a3b48c...` MATCH |

Additional governance checks:

- 89-entry global unresolved evidence register: **89 entries unchanged**; SHA-256 `d29b3f8a2ef2e90a9279f12ab2ce26e1a68d9f2edbb88500db33068c4ece740b`.
- GUR-061 row: unchanged `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed`.
- Phase 3 administrative closure `P3-AC-2026-12-10`: unchanged; WP01–WP03 `CLOSED_WITH_UNRESOLVED_EVIDENCE`, WP04 `PARTIAL`.
- Phase 3 package manifests: `administrative_closure` 6/6, `global_reconciliation_closure_readiness` 11/11, conformance 6/6.
- PCE-WS-01 and PCE-WS-02 work packages and independent acceptances: manifests verify; sealed.
- Commit `f32056f` changed only 8 PCE-WS-03 files (report, `01`–`05`, `07`, manifest); `06` was unchanged from `83321806`.
- The target package was not modified by this audit.
- This audit output directory is additive and separate; the target remains exactly 9 files.

---

## 9. Findings and retained limitations

### 9.1 Findings

**No material defects, no new FAILs, and no integrity failures were found.**

The prior F-01..F-04 findings are closed at the delivery level. F-02b is resolved in favour of the recorded canonical hashes, because the six re-audit prefixes are not reproducible from either audited commit.

### 9.2 Retained limitations

These are limitations of the static evidence, not defects in the deliverable:

1. Cross-level pointer identity of inventory items and pawn instances is not proven.
2. Global money/ammo and inventory-membership conservation is not proven.
3. No single end-to-end cross-level transfer has been traced as an atomic operation.
4. The native inventory-transfer helper identity (the “natively” part of GUR-061) is not established.
5. `__NFUN_272__` token 272 is source-semantically confirmed but not independently ELF-registered/address-verified.
6. Other `bTakePlayerInventory` set paths and exact runtime conditions are not exhaustively traced.

None of these limitations is silently upgraded in the target package.

---

## 10. New FAILs

**0 new FAILs.** Target validation: 23 PASS / 2 NOT_VERIFIABLE / 0 FAIL. Independent reconciliation: 25/25 rows accounted for; 0 discrepancies.

---

## 11. Recommended next research (separate authorization required)

1. Deep bounded dataflow of `UPendingLevel` construction/population and the native travel path, to identify any native inventory-transfer helper (GUR-061).
2. Runtime or `.usa` observation of pointer identity and inventory conservation across jail/travel transitions, under a separate authorization.
3. ELF registration-chain analysis for token 272 (`SetOwner`) if that mapping is required beyond source semantics.
4. Exhaustive tracing of `bTakePlayerInventory` set paths, including mod/config paths and per-level conditions.

These are outside this independent acceptance audit and were not performed.

---

## 12. Audit artifacts produced (exactly 10 files)

1. `PCE_WS03_INDEPENDENT_ACCEPTANCE.md` — this report
2. `01_ARTIFACT_INTEGRITY.csv` — 9 target artifacts and 8/8 manifest verification
3. `02_SOURCE_HASH_PROVENANCE_REVIEW.csv` — 22 source files; SHA-256, Git blob SHA-1, GitHub raw/API checks
4. `03_OWNERSHIP_MODEL_AND_TOKEN_REVIEW.csv` — OWN-001..OWN-010 review
5. `04_TRANSFER_CALLSITE_REVIEW.csv` — CS-001..CS-014 review
6. `05_LIFECYCLE_AND_DEPENDENCY_REVIEW.csv` — ST-001..ST-008 and DEP-001..DEP-009 review
7. `06_GUR061_DISPOSITION_REVIEW.csv` — DISP-01..DISP-09 and overall disposition
8. `07_VALIDATION_REPRODUCTION.csv` — all 25 target validation rows independently reconciled
9. `08_GOVERNANCE_AND_BASELINE_REVIEW.csv` — baselines, register, closure, seals, and authorization
10. `MANIFEST.sha256` — covers files 1–9, excludes itself

**Manifest verification:** 9/9 covered-file hashes match; `MANIFEST.sha256` self-excluded; audit directory contains exactly 10 files.

**No protected records modified:** PCE-WS-03 originals untouched; Phase 2/3 records, WP01–WP04, 89-entry register, GUR-061, closure records, PCE-WS-01, PCE-WS-02, DB, ELF, Parser V2.1, and WP03 disassembly unchanged.

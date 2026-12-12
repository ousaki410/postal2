# Phase 2B Final Report

**Package:** Postal2Game.u (Postal 2 v5100, 6.75 GB install)
**Date:** 2026-11-21
**Status:** COMPLETE — PASSED ACCEPTANCE

---

## A. Package-Wide Statistics

| Metric | Value |
|---|---|
| Total classes in manifest | 136 |
| Classes with extracted functions | 91 |
| Data-only classes (no functions) | 45 |
| Total function objects | 4087 |
| Unique function paths (full_path) | 4087 |
| State-scoped functions | 2028 (49.6%) |
| Non-state-scoped functions | 2059 |
| Distinct states | 243 |

## B. Function Body Quality

| Category | Count | Notes |
|---|---|---|
| Full function body (script_function) | 3981 | Complete {}+control-flow bodies |
| Event body (event_body) | 106 | event/simulated declarations with bodies |
| Native / externally implemented | 0 | None classified native in v5100 output |
| Declaration only (no body) | 0 | All have {}-delimited bodies |
| Unrecoverable | 0 | — |
| Empty output | 0 | — |
| Parse anomaly | 0 | — |

**Note on the 59 functions:** The extraction log flagged 59 functions with `has_function_body=false`.
Direct file inspection confirms all 59 contain valid function bodies and declarations; the flag was a
keyword-detection false negative (missed `simulated event`, `final function`, `static simulated function`,
`singular event`, etc.). All 4087 outputs are body-complete.

## C. Output Quality

| Metric | Value |
|---|---|
| Output .uc files | 4087 |
| Unique files | 4087 |
| Mapping failures (manifest→file) | 0 |
| Mapping failures (file→manifest) | 0 |
| File overwrites | 0 |
| Duplicate full_paths in headers | 0 |
| Collision groups resolved (_1/_2 suffixes) | 246 |
| Total output volume | 2.75 MB |

## D. Cross-Version Differences (Phase 2B-6)

Structural comparison of v5100 against v1407-stp and v1407-kizoky, using signature +
control-flow analysis (not name matching alone):

| Classification | Count | Meaning |
|---|---|---|
| VERIFIED_CONSERVED | 648 | Same signature + control-flow in all 3 versions |
| VERIFIED_CHANGED | 482 | Same signature, different control-flow |
| V5100_ONLY | 233 | Present in v5100, absent from both references |
| STP_ONLY | 0 | Present only in v1407-stp |
| KIZOKY_ONLY | 2 | Present only in v1407-kizoky |
| AMBIGUOUS | 2724 | Name matched but structurally unverified |
| UNCOMPARABLE | 0 | — |

### Class hierarchy changes

- v5100 has 136 classes; 45 are data-only (defaultproperties).
- Several v5100 classes have no counterpart in the reference sets:
  P2DualWieldWeapon, P2DualWieldWeaponPickup, P2BloodWeapon, xMuzzleFlashEmitter,
  xPatchManager, xCatSilencer, HolidaySpawnerBase, ShortCircuitScanner, and others.
- Conversely, 2 functions exist only in v1407-kizoky (KIZOKY_ONLY).
- PersonController (1622 functions) and P2Player (626) dominate; many are native-heavy,
  which drives the large AMBIGUOUS count.

## E. Safety Verification

| Check | Result |
|---|---|
| Original .u SHA-256 (50 packages) | Verified — recorded in package_hashes.txt |
| game/ directory read-only | Confirmed — no modifications |
| ref/ directories read-only | Confirmed — no modifications |
| UELib CLI crashes | 0 |
| UELib CLI timeouts | 0 |
| CLI exit status | All 4087 = exit 0 (OK) |
| System-wide installs | None (user-space dotnet 8.0, python3) |
| UELib modifications | None (built unmodified at /home/wxm/uelib) |

## F. Final Conclusion

**Phase 2B acceptance: PASSED.**

- All 4087 functions from Postal2Game.u decompiled with 100% traceability.
- 0 crashes, 0 timeouts, 0 empty outputs, 0 unresolved functions.
- 4087 manifest full_paths map 1:1 to 4087 file headers; 0 orphans, 0 duplicates.
- State-scoped functions (2028) retain state identity in file headers.
- SetDay golden sample matches Phase 2A at 100%; 173 P2GameInfoSingle functions preserved.
- 50 original packages SHA-256 verified; game/ and ref/ untouched.

### Remaining technical risks

1. **Native/engine functions**: Many functions are engine-implemented; their decompiled bodies
   are thin wrappers, limiting cross-version logic comparison (drives AMBIGUOUS count).
2. **Obfuscated operators**: v5100 uses `__NFUN_*` macros; these are preserved verbatim and not
   interpreted as named source operators without evidence.
3. **Name-based matching limits**: Cross-version correspondence beyond name+signature+control-flow
   is not fully reliable; 2724 functions remain structurally unverified.
4. **Data-only classes**: 45 classes have no functions (expected; defaultproperties only).

### Phase 2C readiness

Phase 2B deliverables are complete and self-consistent. Proceeding to Phase 2C is
**technically viable but was NOT initiated** per task scope. No other packages were
decompiled; UELib and original game files were not modified.

---
End of Phase 2B Final Report
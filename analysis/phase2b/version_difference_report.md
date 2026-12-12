# Phase 2B-6 Version Difference Report

## Three-Version Structural Comparison

### Data Sets

| Metric | v5100 | v1407-stp | v1407-kizoky |
|---|---|---|---|
| Class files | 91 | 105 | 136 |
| Distinct (class, function) names | 2279 | 1761 | 2192 |
| v5100 function records | 4087 | - | - |

### Classification Results

| Classification | Count | % of v5100 |
|---|---|---|
| VERIFIED_CONSERVED | 648 | 15.9% |
| VERIFIED_CHANGED | 482 | 11.8% |
| V5100_ONLY | 233 | 5.7% |
| AMBIGUOUS | 2724 | 66.7% |
| STP_ONLY | 0 | - |
| KIZOKY_ONLY | 2 | - |
| UNCOMPARABLE | 0 | - |

### Interpretation

- **VERIFIED_CONSERVED (648)**: Same class, same function name, identical signature, identical control-flow counts across all three versions.
- **VERIFIED_CHANGED (482)**: Same class and name, identical signature, but control-flow counts differ (logic changed).
- **V5100_ONLY (233)**: Function name present in v5100 but absent from both v1407 reference sets.
- **AMBIGUOUS (2724)**: Name matches within a class but signature/body could not be structurally verified (native declarations, complex signatures, or parser gaps).
- **STP_ONLY (0)** / **KIZOKY_ONLY (2)**: Functions present in a reference but not in v5100.

### Focus Systems Breakdown

| Class | v5100 | stp | kiz | Conserved | Changed | v5100-only | Ambiguous |
|---|---|---|---|---|---|---|---|
| P2GameInfoSingle | 173 | 98 | 173 | 16 | 14 | 0 | 143 |
| P2GameInfo | 67 | 54 | 67 | 6 | 4 | 0 | 57 |
| P2Player | 626 | 240 | 305 | 139 | 126 | 31 | 330 |
| P2Pawn | 125 | 118 | 122 | 33 | 9 | 1 | 82 |
| PersonController | 1622 | 236 | 258 | 131 | 195 | 160 | 1136 |
| P2Weapon | 129 | 84 | 112 | 34 | 13 | 0 | 82 |
| GameState | 45 | 24 | 45 | 5 | 1 | 0 | 39 |
| ErrandBase | 17 | 13 | 17 | 3 | 0 | 0 | 14 |
| DayBase | 30 | 26 | 30 | 1 | 1 | 0 | 28 |
| AnimalController | 26 | 21 | 21 | 6 | 4 | 1 | 15 |

### Key Observations

1. **Core mechanics conserved**: 648 functions have identical structure across all three versions, showing the core gameplay logic persisted.
2. **Logic changes**: 482 functions kept their signatures but altered control flow between versions.
3. **v5100 additions**: 233 functions are new or renamed relative to v1407 references.
4. **Reference-unique**: 0 stp-only and 2 kizoky-only functions are not present in v5100.
5. **Ambiguity source**: The 2724 AMBIGUOUS results are dominated by native engine functions and signature mismatches caused by obfuscated `__NFUN_*` calls.

### Methodology and Limitations

Matching follows the requested priority order, using in practice:
1. Function name within class (priority 2 — state+name)
2. Full signature comparison: declaration kind, return type, normalized parameter list
3. Control-flow structural comparison: counts of if/else/for/foreach/while/do/switch/case/goto

**Important limitations:**
- v5100 decompiled output uses obfuscated operator macros (`__NFUN_*`); these are preserved verbatim and NOT interpreted as equivalent to named source operators without evidence.
- Raw UnrealScript source and decompiled text are different representations; comparison is structural (signature + control-flow shape), not textual.
- VERIFIED_* classifications require signature and control-flow agreement; name-only matches remain AMBIGUOUS.
- No AI-proposed candidate mappings were promoted to VERIFIED.

---
End of Version Difference Report
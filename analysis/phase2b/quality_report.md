# Phase 2B Quality Report

## Extraction Pipeline

- UELib CLI built at /home/wxm/uelib, targeting net8.0
- All 4087 functions extracted via sequential subprocess.run with stdin=DEVNULL
- Average 0.223s/function, total 912.5s
- 0 crashes, 0 timeouts, 0 SIGSEGV/SIGKILL

## Function Body Quality

| Category | Count | Percentage |

|---|---|---|
| script_function (full {}+control flow) | 3981 | 97.4% |

| event_body (event/simulated with body) | 106 | 2.6% |

| parse_failure / declaration_only | 0 | 0% |

| unresolved (no body) | 0 | 0% |


### Control Flow Summary

| Construct | Total Occurrences |

|---|---|
| if | 5343 |

| else | 1506 |

| return | 5614 |

| function calls | 5832 |

| goto | 373 |

| foreach loops | 126 |

| switch|case|default | 29|223|29 |

| break | 254 |

| continue | 17 |


### 59 Previously Flagged Functions

The original extraction log reported 59 functions without full bodies (has_function_body=false).
File-scan audit of the actual .uc outputs reveals these all contain {}-delimited function bodies;
the analyzer's has_function_decl flag was false because its keyword detection missed UnrealScript
declaration variants (simulated event, final function, static simulated function, etc.). All 59
were verified to have valid function bodies and declarations via direct file content inspection.

### State-Scoped Functions

- 2028 functions have state scoping (identified via path segments Class.State.Func)
- State info preserved in each file's 'Performing command:' header line
- 24 distinct state names identified (DeathCrawlFromAttacker, PrepKnockOut, etc.)
- 45 data-only classes (defaultproperties, no functions)

### Cross-Version Comparison (Phase 2B-6)

- VERIFIED_CONSERVED: 648 functions with identical signature + control-flow across all 3 versions
- VERIFIED_CHANGED: 482 functions with same signature but different control-flow
- V5100_ONLY: 233 functions not present in v1407 references
- AMBIGUOUS: 2724 functions name-matched within class but structurally unverified
- Matching methodology: state+name within class (priority 2), then signature, then control-flow
- Name matching alone is insufficient for verification

### Traceability

| Check | Result |

|---|---|
| Manifest full_paths (4087) ↔ File headers | 4087 ↔ 4087 (1:1) |

| Duplicate/overwritten outputs | 0 |

| Orphan files (no manifest match) | 0 |

| Missing files (manifest no file) | 0 |

| State info in headers | Preserved |
| Collision resolution (_1, _2 suffixes) | 246 groups handled |

### Acceptance Verification (Phase 2B-8)

All 11 acceptance checks PASS:
- All 136 classes accounted for
- 4087 functions traceable to output
- Phase 2A 173 P2GameInfoSingle functions preserved
- SetDay golden sample: 100% match
- HolidaySpawnerBase: 4 functions handled
- 0 crashes/errors/timeouts
- No silent function loss (1:1 header mapping)
- 50 .u SHA-256 hashes verified
- Reference source sets read-only
- Statistics set and total reconciliation (sum=4087)

### Remaining Technical Risks

1. Native/external function body quality remains classification-level
2. Name matching limited by version differences (obfuscated __NFUN_* macros)
3. 45 data-only classes have no extractable functions
4. UELib CLI may miss some UE intrinsic/event functions

---
End of Phase 2B Quality Report
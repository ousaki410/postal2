# Phase 3 Verification Strategy

**Project root:** `/home/ou/Projects/postal_rebuilt`
**Output directory:** `analysis/phase3/planning/`
**Phase:** Phase 3.0 — Verification Planning
**Execution model:** Static reverse engineering, read-only source access, new artifacts only.

---

## 1. Objective

Create a prioritized, dependency-aware verification plan from the Phase 2 final unresolved register. Phase 3 verifies mechanisms, not just relationships. A plausible sequence is not a proven mechanism, and an unresolved mechanism must remain unresolved until its implementation is evidenced.

## 2. Source of Truth

The 22 independent open research questions from `analysis/phase2_final_architecture/13_GLOBAL_UNRESOLVED_REGISTER.csv`:

| Origin | Count |
|---|---|
| Integration A | 7 |
| Integration B | 4 |
| Integration C (C-only) | 3 |
| Phase 2G | 8 |
| **Total** | **22** |

Larger Phase 2D/E/F unresolved populations are inspected separately and kept distinct from the 22-question aggregate.

## 3. Prioritization Model

Each question is scored on six dimensions (1–5):

- Architectural impact
- Cross-system dependency
- Evidence feasibility
- Expected research value
- Estimated analysis complexity
- Risk of misleading conclusions

Priority groups:

- **P0**: Blocks a fundamental architecture or persistence conclusion (4 questions)
- **P1**: Materially affects cross-system behavior (6 questions)
- **P2**: Affects a specific subsystem or property family (12 questions)
- **P3**: Low-impact classification, naming, or documentation uncertainty (0 questions)

No fixed number of questions is forced into each group.

### P0 Questions (4)
- B-E041: Actor.Destroyed native call/dispatch timing
- B-E042: Save routine bodies and save file format
- B-E043: Runtime ordering death→respawn→save→day transition
- 2G-Q07: Save/load serialisation of inventory

### P1 Questions (6)
- UQ-03: PlayerController PreBeginPlay guard
- UQ-05: Initial Level.NetMode
- UQ-06: Initial bGameRelevant
- UQ-07: Actor.PreBeginPlay null receiver
- B-E044: Day-transition write sites
- 2G-Q02: Whether death drops or destroys inventory

### P2 Questions (12)
- UQ-08, P008, S002 (Integration A)
- UQ-09, UQ-10, UQ-11 (Integration C-only)
- 2G-Q01, 2G-Q03, 2G-Q04, 2G-Q05, 2G-Q06, 2G-Q08 (Phase 2G)

## 4. Verification Methods

| Method | Applicability | Runtime Required | Save Access Required |
|---|---|---|---|
| STATIC_SOURCE | 17 questions | No | No |
| STATIC_BINARY | 3 questions | No | No |
| NOT_RESOLVABLE_WITH_CURRENT_INPUTS | 2 questions | Yes | Yes |

No question is assigned to RUNTIME_VERIFICATION_NOT_AUTHORIZED or SAVE_FILE_VERIFICATION_NOT_AUTHORIZED as a primary method. Where a question cannot be resolved statically, it is explicitly marked NOT_RESOLVABLE_WITH_CURRENT_INPUTS and additional authorization would be needed.

## 5. Key Dependencies

- B-E042 (save routine bodies) blocks B-E043 (cross-session ordering)
- 2G-Q07 (inventory serialization) depends on B-E042 (save serializer)
- 2G-Q04 (money survival across day change) depends on 2G-Q07
- B-E041 (destruction timing) relates to UQ-07 (null receiver semantics)

## 6. Scope Boundaries

- No game execution
- No save file access
- No modification of game resources, SQLite, WAL, or SHM
- No fresh UELib extraction or Parser V2.1 modification
- Phase 2 artifacts remain immutable

## 7. Acceptance Criteria

A finding is accepted as:
- `CONFIRMED`: direct evidence supports the exact claim
- `PARTIALLY_CONFIRMED`: part supported, key mechanism unknown
- `INFERRED`: plausible but not directly demonstrated
- `UNRESOLVED`: insufficient evidence

A work package may be artifact-conformant while mechanism research remains PARTIAL. Completion is not defined by file count.

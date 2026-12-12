# Phase 3 Scope Boundaries

**Project root:** `/home/ou/Projects/postal_rebuilt`
**Phase:** Phase 3.0 — Verification Planning

---

## 1. Authorized Research Methods

- Existing extracted source analysis
- Existing database research output review
- Read-only SQLite queries where necessary
- Targeted static binary/ELF inspection
- Existing disassembly and call-site analysis
- Cross-reference analysis
- Additional evidence trace creation
- Controlled comparison of existing source and binary evidence
- New research reports, CSVs, manifests, and diagrams

## 2. Not Currently Authorized (require separate explicit authorization)

- Running POSTAL 2
- Runtime gameplay experiments
- Controlled behavioral observation
- Reading or loading actual game save files
- Creating or modifying actual game saves
- Modifying `.u`, `.fuk`, ELF, `.int`, `.ini`, or other game resources
- Modifying the SQLite database, WAL, or SHM
- Modifying Parser V2.1 or importer code
- Fresh UELib extraction
- Rebuilding UELib
- Installing large new analysis environments
- Uploading original game assets

## 3. Immutable Inputs

Phase 2 final architecture (`analysis/phase2_final_architecture/`) is the immutable research baseline:

- 25 deliverables
- 164 canonical nodes
- 75 canonical edges (45 confirmed retained, 17 downgraded/excluded, 13 originally excluded)
- 406 evidence traces
- 22 independent open research questions
- All freeze manifests and source hashes

Phase 2D/E/F/G and Integration A/B/C remain immutable inputs. No Phase 2 artifact may be edited or regenerated.

## 4. Work Packages

- **Phase 3.0**: Verification planning (this stage)
- **Phase 3.1**: Player State Persistence — static verification (P0)
- **Phase 3.2**: Native Actor Lifecycle — static verification (P0)
- **Phase 3.3**: Day/Level Transition Verification and other targeted mechanisms (future, based on Phase 3.0 priorities)

Phase 3.3 is NOT started and NOT authorized by this planning stage.

## 5. Stop Conditions

Stop an individual investigation when:
- Source evidence is absent
- The native body cannot be located
- A call-site locator cannot be reproduced
- The serializer implementation is unavailable
- Conflicting evidence cannot be reconciled
- Additional work would require actual save access
- A proposed operation would modify protected resources

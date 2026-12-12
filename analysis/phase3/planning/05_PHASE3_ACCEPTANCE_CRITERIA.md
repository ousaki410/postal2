# Phase 3 Acceptance Criteria

**Project root:** `/home/ou/Projects/postal_rebuilt`
**Phase:** Phase 3.0 — Verification Planning
**Applies to:** Phase 3.0 planning, Phase 3.1 (WP01 Player State Persistence), Phase 3.2 (WP02 Native Actor Lifecycle)
**Not applicable to:** Phase 3.3 (not started, not authorized by this stage)

---

## 1. Purpose

These criteria define what counts as an acceptable Phase 3 verification result. They separate **artifact conformance** (the required files exist and parse) from **mechanism verification** (the evidence actually supports the claim). A work package may be artifact-conformant while its research result remains `PARTIAL` or `UNRESOLVED`.

## 2. Universal Acceptance Criteria

| ID | Criterion | Required result |
|---|---|---|
| UAC-01 | Required deliverables present | Every file named in the Phase 3 authorization is present at the specified path. |
| UAC-02 | CSV parser validity | Every CSV parses with a real RFC 4180-compatible parser; no unclosed quotes, stray delimiters, or malformed rows. |
| UAC-03 | Header integrity | Every CSV has one unique header row; no duplicate column names; every data row has the same field count as the header. |
| UAC-04 | Unique identifiers | Every `evidence_id`, `finding_id`, `trace_id`, `check_id`, `question_id`, `dependency_id`, and `register_id` is unique within its file and, where the schema is shared, across the Phase 3 register. |
| UAC-05 | Traceability resolution | Every traceability row references an evidence ID that exists in its work-package evidence set; every claim-to-evidence reference resolves. |
| UAC-06 | Reproducible locators | Every `SCRIPT_DIRECT` locator identifies an existing file and a line or function-body range that can be re-read without modifying the source. Every `BINARY_DIRECT`/`CALLSITE_DIRECT` locator identifies an ELF virtual address that can be re-disassembled. |
| UAC-07 | Evidence-category discipline | Each finding uses one of the authorized categories: `SCRIPT_DIRECT`, `BINARY_DIRECT`, `CALLSITE_DIRECT`, `NATIVE_DISPATCH_DIRECT`, `PROPERTY_DECLARATION`, `PROPERTY_ASSIGNMENT`, `OBJECT_CREATION_DIRECT`, `OBJECT_DESTRUCTION_REQUEST`, `SERIALIZATION_DIRECT`, `DESERIALIZATION_DIRECT`, `STATE_TRANSITION_DIRECT`, `INFERRED_DEPENDENCY`, `UNRESOLVED`. |
| UAC-08 | Certainty discipline | Each finding uses exactly one of `CONFIRMED`, `PARTIALLY_CONFIRMED`, `INFERRED`, `UNRESOLVED`, and the level matches the evidence actually presented. Repeating an earlier claim does not raise certainty. |
| UAC-09 | Four-part finding | Each finding distinguishes (a) direct observation, (b) implication, (c) remaining unknown, and (d) evidence needed for stronger confirmation. |
| UAC-10 | Phase 2 reconciliation | Each finding states whether it confirms, refines, contradicts, or leaves unchanged the relevant Phase 2 baseline claim. Contradictions are recorded, not silently overwritten. |
| UAC-11 | Protected-source integrity | No `.u`, `.fuk`, ELF, `.int`, `.ini`, SQLite/WAL/SHM, Parser V2.1, importer, or Phase 2 artifact is modified. All manifests still verify. |
| UAC-12 | No prohibited operation | No game execution, runtime gameplay experiment, save-file read/write, fresh UELib extraction, UELib rebuild, large environment install, or game-asset upload is performed or claimed. |
| UAC-13 | Manifest integrity | Each work package has a SHA-256 manifest covering every deliverable except the manifest itself; the manifest verifies from the project root. |
| UAC-14 | Honest status | `PASS`, `FAIL`, and `NOT_VERIFIABLE` are recorded as observed. No count is invented to make a package look complete. |

## 3. Phase 3.0 Planning Acceptance

| ID | Criterion | Required result |
|---|---|---|
| P3.0-AC-01 | 22-question aggregate preserved | `01_UNRESOLVED_QUESTION_PRIORITY.csv` contains exactly the 22 independent questions from the Phase 2 final unresolved register: Integration A 7, Integration B 4, Integration C-only 3, Phase 2G 8. |
| P3.0-AC-02 | Priority distribution | `P0=4`, `P1=6`, `P2=12`, `P3=0`, matching the documented mapping. |
| P3.0-AC-03 | Method distribution | `STATIC_SOURCE=17`, `STATIC_BINARY=3`, `NOT_RESOLVABLE_WITH_CURRENT_INPUTS=2`; no runtime/save-file method assigned as a primary method. |
| P3.0-AC-04 | Dependency integrity | Every dependency endpoint resolves to one of the 22 question IDs; no orphan dependency. |
| P3.0-AC-05 | Scope boundary | `04_PHASE3_SCOPE_BOUNDARIES.md` names every prohibited operation and the Phase 3.3 exclusion. |
| P3.0-AC-06 | Source inventory | `06_PHASE3_SOURCE_INVENTORY.csv` records path, SHA-256, size, read-only status, and intended work package for every source artifact used by Phase 3.0–3.2. |
| P3.0-AC-07 | Planning validation | `PHASE3_PLANNING_VALIDATION.csv` records each check with `PASS`, `FAIL`, or `NOT_VERIFIABLE`. |
| P3.0-AC-08 | Planning manifest | `PHASE3_PLANNING_SHA256_MANIFEST.sha256` covers all planning deliverables and verifies. |

## 4. WP01 Player State Persistence Acceptance

| ID | Criterion | Required result |
|---|---|---|
| WP01-AC-01 | Save request separated from serializer | The report and CSVs distinguish the script save request (`ConsoleCommand("SaveGame <slot>")`) from the engine serializer invocation (`UGameEngine::SaveGame` → `UObject::SavePackage`) and from per-property serialization. |
| WP01-AC-02 | Save callgraph complete to the observed boundary | The callgraph records the script request, the engine command handler, the native save function, the `PreSaveGame`/`PostSaveGame` dispatch sites, the `SavePackage` call site, and the `.usa` filename construction. |
| WP01-AC-03 | Load callgraph complete to the observed boundary | The callgraph records the script load request, `SendPlayerTo`/`SendPlayerEx`, the engine `LoadMap` entry, `PreLoadGame`/`PostLoadGame` dispatch sites, `GetPackageLinker`, `LoadPackage`, `LoadAllObjects`, and `CreateExport` object construction. |
| WP01-AC-04 | Property matrix honest | Every property row states declaration, flags, source/DB locator, whether serialization is directly observed or only inferred, certainty, and the evidence needed for stronger confirmation. |
| WP01-AC-05 | Inventory/weapon matrix honest | The matrix distinguishes actor/object references, class references, array properties, transient properties, and travel-flagged properties; it does not claim per-item serialization without a direct serializer trace. |
| WP01-AC-06 | Identity matrix honest | Object-reference identity is marked `PARTIALLY_CONFIRMED`/`INFERRED` unless both the save-side mapping and load-side resolution are directly evidenced. |
| WP01-AC-07 | Post-load restoration distinguished | `PostLoadGame` hook execution is not treated as proof of successful cross-session state restoration; each restoration row states what is directly observed and what remains runtime-dependent. |
| WP01-AC-08 | Unresolved register | Every unresolved save/load question has an ID, the missing evidence, the blocking condition, and the evidence needed to resolve it. |
| WP01-AC-09 | Traceability | Every WP01 finding has a traceability row with source path, SHA-256, locator, category, certainty, claim, limitation, and Phase 2 relationship. |
| WP01-AC-10 | Validation and manifest | `09_P3_WP01_VALIDATION.csv` records PASS/FAIL/NOT_VERIFIABLE; `P3_WP01_SHA256_MANIFEST.sha256` verifies. |

## 5. WP02 Native Actor Lifecycle Acceptance

| ID | Criterion | Required result |
|---|---|---|
| WP02-AC-01 | Spawn dispatch direct | The spawn matrix records the native `ULevel::SpawnActor` call sites for construction, `PreBeginPlay`, `BeginPlay`, `PostBeginPlay`, native `SetInitialState`, and script `SetInitialState`, in observed order. |
| WP02-AC-02 | Delete-me checks | The matrix records the `bDeleteMe` checks that can abort the spawn lifecycle and the exact addresses. |
| WP02-AC-03 | Destroy request separated from destruction | The report distinguishes the script `Destroy()` request, `AActor::Destroy`, `ULevel::DestroyActor`, `UObject::ConditionalDestroy`, and `UObject::Destroy`. |
| WP02-AC-04 | Destroyed dispatch located | The report records the `ENGINE_Destroyed` dispatch sites, the `bDeleteMe` write, and the `ConditionalDestroy` call, and states the path conditions and remaining unknown. |
| WP02-AC-05 | No conflation | The report does not claim that `AActor::Destroy` itself dispatches `Destroyed`; the observed dispatch is in `ULevel::DestroyActor`. |
| WP02-AC-06 | Deferred destruction honest | Any deferred/callback behavior is marked `UNRESOLVED` unless a direct call site or callback registration is shown. |
| WP02-AC-07 | Pawn/Controller lifetime | The matrix distinguishes script `Pawn.Destroyed`, `Controller.PawnDied`, `PlayerController.PawnDied`, `Controller.Possess`, `Pawn.PossessedBy`, `Pawn.UnPossessed`, `Controller.Destroyed`, and `PlayerController.Destroyed`, with locators. |
| WP02-AC-08 | PRI/GRI reconciliation | The reconciliation states GRI creation, PRI creation, GRI assignment, PRI array insertion, PRI destruction, and the unresolved removal path, without upgrading Phase 2 uncertainty. |
| WP02-AC-09 | Traceability | Every WP02 finding has a traceability row with source path, SHA-256, locator, category, certainty, claim, limitation, and Phase 2 relationship. |
| WP02-AC-10 | Validation and manifest | `09_P3_WP02_VALIDATION.csv` records PASS/FAIL/NOT_VERIFIABLE; `P3_WP02_SHA256_MANIFEST.sha256` verifies. |

## 6. Evidence and Certainty Rules

1. **Direct observation** means the cited source line, property declaration, or ELF instruction was read in this phase and supports the stated mechanism.
2. **Implication** is a conclusion that requires at least one inferential step; it must be labelled `INFERRED` or `PARTIALLY_CONFIRMED`.
3. **Remaining unknown** is mandatory. A finding with no stated unknown is treated as overclaimed unless the claim is a pure existence/locator fact.
4. **Evidence needed** must name a concrete artifact or operation that could strengthen the finding (for example, a specific function body, a specific call site, or a runtime observation that is not authorized here).
5. **No certainty inflation by repetition.** A claim repeated across Phase 2 reports remains at its original certainty unless new direct evidence is presented in this phase.
6. **No runtime substitution.** A static call site does not prove that the call executed, that it succeeded, or that the resulting state persisted across sessions.

## 7. Validation Status Rules

- `PASS`: the check was executed and the observed result matches the expected result.
- `FAIL`: the check was executed and the observed result does not match the expected result.
- `NOT_VERIFIABLE`: the check cannot be executed with the authorized inputs, or the required evidence is absent. The reason must be recorded.
- `NOT_APPLICABLE`: the check does not apply to the artifact; use sparingly and state why.

## 8. Stop Conditions

Stop an individual investigation and record `UNRESOLVED` when:

- the source body is absent from the extracted source set;
- the native body or call site cannot be located reproducibly;
- the serializer/deserializer implementation needed for the claim is unavailable;
- evidence conflicts cannot be reconciled from static inputs;
- the next step would require reading or writing an actual save file;
- the next step would require running the game;
- the next step would modify a protected resource.

Stopping is an acceptable outcome. Fabricating a result is not.

## 9. Phase 3.3 Gate

Phase 3.3 (day/level transition verification and other targeted mechanisms) must not start until:

1. Phase 3.0 planning is validated and manifested;
2. WP01 and WP02 are validated and manifested;
3. the verification register reconciles all new findings against the Phase 2 baseline;
4. the remaining unresolved register is updated with the new stop conditions;
5. separate authorization for Phase 3.3 is recorded.

This document does not authorize Phase 3.3.

## 10. Sign-Off Checklist

- [ ] Phase 2 final manifest verifies.
- [ ] Phase 2 A/B/C freeze manifests verify.
- [ ] Phase 3.0 planning manifest verifies.
- [ ] WP01 manifest verifies.
- [ ] WP02 manifest verifies.
- [ ] Verification register manifest verifies.
- [ ] No protected source modified.
- [ ] No game execution or save-file access performed.
- [ ] Final Phase 3 progress report records all 14 required items.

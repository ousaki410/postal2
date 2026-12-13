# Repository Architecture

**Project:** POSTAL 2 v5100 static reverse-engineering archive
**Repository root:** `/home/ou/Projects/postal_rebuilt`
**Document status:** Navigation aid derived from a read-only repository audit on 2026-12-13
**Canonical closure status:** `CLOSED_WITH_UNRESOLVED_EVIDENCE`
**Research completeness:** `PARTIAL`

---

## 1. What this repository is

This is not a game source tree and it is not a runnable reconstruction. It is a
**static reverse-engineering evidence archive** built from the shipped POSTAL 2
v5100 Linux build. It contains:

- decompiled UnrealScript function bodies,
- extracted package/class/function manifests,
- a normalized SQLite metadata database,
- thematic analysis packages for properties, NPC/AI, weapons, world/level,
  inventory, and economy,
- cross-system integration packages,
- a final architecture/closure layer,
- Phase 3 and post-closure governance records.

The repository is **read-only research evidence**. No game execution, `.usa`
save-file access, runtime observation, or new UELib extraction is authorized by
the existing closure records.

### Size and shape (2026-12-13 audit)

| Metric | Value |
|---|---:|
| Files excluding `.git` | 26,385 |
| Git-tracked files | 20,761 |
| Total on-disk size excluding `.git` | ~9.63 GB |
| Python source files | 128 |
| Markdown documents | 242 |
| CSV artifacts | 1,008 |
| `.uc` UnrealScript files | 22,932 |
| Decompiled function files | 18,965 |
| SQLite databases | 2 (one populated, one 0-byte placeholder) |
| SHA-256/MD5 manifests | 125 (117 `.sha256`, 8 `.md5`) |

The bulk of the byte count is local-only and untracked: the 2.7 GB
`postal_2_v5100.run` installer and the `game/` installation. Neither is
committed. The tracked evidence is the analysis, decompiled output, database,
reference source, and documentation.

---

## 2. Architectural layers

The repository has six layers. Evidence flows downward; governance flows back
upward only as status records, never as retroactive evidence.

```
┌──────────────────────────────────────────────────────────────────────┐
│ L5  GOVERNANCE / CLOSURE                                             │
│     phase3/  post_closure/  closure errata  acceptance records       │
│     Status only; does not create new mechanism evidence              │
└───────────────────────────────▲──────────────────────────────────────┘
                                │ status records
┌───────────────────────────────┴──────────────────────────────────────┐
│ L4  INTEGRATION / FINAL ARCHITECTURE                                 │
│     phase2_integration_a/b/c  phase2_final_architecture              │
│     14 subsystems, 164 nodes, 75 edges, 406 evidence traces          │
└───────────────────────────────▲──────────────────────────────────────┘
                                │ consolidated claims
┌───────────────────────────────┴──────────────────────────────────────┐
│ L3  THEMATIC RESEARCH                                                │
│     2D property recovery     2E NPC/AI + weapons                     │
│     2F world/level/travel    2G inventory/economy                    │
│     Artifact CSVs + reports + diagrams                               │
└───────────────────────────────▲──────────────────────────────────────┘
                                │ queries and derived artifacts
┌───────────────────────────────┴──────────────────────────────────────┐
│ L2  CANONICAL DATABASE                                               │
│     database/schema.sql  database/postal2_reverse.sqlite3            │
│     50 packages / 2,777 classes / 18,965 functions / 10,354 props    │
└───────────────────────────────▲──────────────────────────────────────┘
                                │ importers
┌───────────────────────────────┴──────────────────────────────────────┐
│ L1  INVENTORIES / EXTRACTION MANIFESTS                               │
│     phase2a function manifest + hashes                               │
│     phase2b Postal2Game class/function manifests                     │
│     phase2c 49-package class/function/dependency manifests           │
└───────────────────────────────▲──────────────────────────────────────┘
                                │ extraction
┌───────────────────────────────┴──────────────────────────────────────┐
│ L0  RAW EVIDENCE                                                     │
│     game/*.u (local-only)   postal_2_v5100.run (local-only)          │
│     ref/v1407-stp, ref/v1407-kizoky (submodules)                     │
│     decompiled/ (135 class files)                                    │
│     decompiled_functions/ (18,965 function files)                    │
└──────────────────────────────────────────────────────────────────────┘
```

### L0 — Raw evidence

- `game/POSTAL 2/System/*.u` — the shipped v5100 packages. Local-only,
  untracked, required for any new extraction.
- `postal_2_v5100.run` — the 2.7 GB installer. Local-only, untracked.
- `ref/v1407-stp/` and `ref/v1407-kizoky/` — two v1407 UnrealScript reference
  trees, registered as git submodules. They are **reference evidence**, not the
  v5100 source.
- `decompiled/` — 135 class-level `.uc` exports.
- `decompiled_functions/` — 18,965 per-function `.uc` exports. This is the
  primary body evidence for call-chain work.

### L1 — Inventories and extraction manifests

- `analysis/phase2a/` — 50-package SHA-256 baseline and the 4,087-function
  Postal2Game manifest.
- `analysis/phase2b/` — Postal2Game extraction: 136 classes and 4,087
  functions, plus body classification and comparison artifacts.
- `analysis/phase2c/` — the 49 remaining packages: 2,641 classes, 14,878
  functions, package dependency graph, and hierarchy resolution.

### L2 — Canonical database

`database/postal2_reverse.sqlite3` is the only populated database. It is a
**metadata catalog**, not a call graph. It stores packages, classes,
inheritance, functions, states, properties, and package imports. Seven tables
are defined but empty, most importantly `function_calls` and `evidence`.

### L3 — Thematic research

- `analysis/phase2d/property_recovery/` — property provenance recovery across
  23 sealed batches, parser V2/V2.1, global audit, and global closure.
- `analysis/phase2e/` — NPC/AI and weapons/combat analyses.
- `analysis/phase2f/` — world, map, level, travel, trigger, and day
  integration analyses.
- `analysis/phase2g/` — inventory and economy analyses.

### L4 — Integration and final architecture

- `analysis/phase2_integration_a/` — player lifecycle, GRI/PRI, pawn spawn,
  and mutator dependency.
- `analysis/phase2_integration_b/` — player state persistence.
- `analysis/phase2_integration_c/` — cross-system event/state graph.
- `analysis/phase2_final_architecture/` — 14-subsystem registry, 164 canonical
  nodes, 75 relationship edges (45 confirmed, 5 inferred, 25 unresolved), 406
  evidence traces, and 22 unique open questions.

### L5 — Governance and closure

- `analysis/phase3/` — WP01–WP04 workstreams, validation registers,
  independent acceptance, errata, and the administrative closure record.
- `analysis/post_closure/` — GUR-061 static research, native helper mapping,
  native inventory transfer, semantic claim remapping, and unresolved evidence
  triage.
- Sealed manifests and acceptance packages under the integration and Phase 3
  directories.

---

## 3. Two parallel evidence routes

A frequent mistake is to treat the database as the complete evidence graph. It
is not. There are two routes:

### Route A — Metadata route (database)

```
.u package
  → phase2a/2b/2c manifest
  → import_packages / import_classes / import_functions /
    import_references / import_properties
  → SQLite tables
  → phase2e/f/g queries
  → integration/final architecture
```

This route establishes **what exists**: package identity, class hierarchy,
function inventory, state scope, property declarations, and package imports.
It does **not** establish **what calls what**, because `function_calls` is empty.

### Route B — Body route (decompiled functions)

```
.u package
  → UELib obj decompile
  → decompiled_functions/<Package>/<Class>/<Function>.uc
  → manual/AST extraction of named calls and operators
  → phase2e/f/g call-edge artifacts
  → integration/final architecture
```

This route establishes **observed static call sites**. It is weaker than it
looks:

- UELib renders many operators and native calls as `__NFUN_*`, losing names.
- State-scoped functions can share names with class-level functions.
- 490 functions are native and have no script body.
- The reference trees are v1407, not v5100; cross-version use is inference.

Any claim that depends on a call edge must say which route supplied it.

---

## 4. Subsystem map

The final architecture registry defines 14 subsystems. No subsystem is fully
complete; all are `PARTIAL`, `SELECTED_PARTIAL`, or `UNRESOLVED`.

| ID | Subsystem | Research status | Evidence coverage |
|---|---|---|---|
| `CORE_ENGINE` | Core Engine | `PARTIAL` | `SELECTED_PARTIAL` |
| `ACTOR_LIFECYCLE` | Actor Lifecycle | `PARTIAL` | `SELECTED_PARTIAL` |
| `GAMEINFO_MUTATOR` | GameInfo and Mutator | `PARTIAL` | `SELECTED_PARTIAL` |
| `PLAYER_CONTROLLER` | PlayerController | `PARTIAL` | `SELECTED_PARTIAL` |
| `PAWN` | Pawn | `PARTIAL` | `SELECTED_PARTIAL` |
| `PRI_GRI` | PRI and GRI | `PARTIAL` | `SELECTED_PARTIAL` |
| `NPC_AI` | NPC and AI | `UNRESOLVED` | `SELECTED_PARTIAL` |
| `WEAPONS_COMBAT` | Weapons and Combat | `UNRESOLVED` | `SELECTED_PARTIAL` |
| `WORLD_LEVEL` | World and Level | `SELECTED_PARTIAL` | `SELECTED_PARTIAL` |
| `ERRAND_DAY` | Errand and Day | `PARTIAL` | `SELECTED_PARTIAL` |
| `INVENTORY` | Inventory | `UNRESOLVED` | `SELECTED_PARTIAL` |
| `ECONOMY` | Economy | `UNRESOLVED` | `SELECTED_PARTIAL` |
| `SAVE_LOAD` | Save and Load | `UNRESOLVED` | `SELECTED_PARTIAL` |
| `LEVEL_TRAVEL` | Level Travel | `PARTIAL` | `SELECTED_PARTIAL` |

Source: `analysis/phase2_final_architecture/01_FINAL_SUBSYSTEM_REGISTRY.csv`.

The registry CSV has 14 rows. The final report prose says "13 subsystems" in one
sentence and "14 subsystems" in another; the CSV is authoritative for the count.
This is a documentation inconsistency, not an evidence change.

---

## 5. Core game-code chains at a glance

Detailed evidence tables and caveats are in
[`CORE_MODULES_CATALOG.md`](./CORE_MODULES_CATALOG.md). The four highest-value
chains are:

### 5.1 Level travel

`Telepad.Touch`
→ `P2GameInfoSingle.WillPlayerBeDivertedHome`
→ `Telepad.SaveNearbyPawns` / `SaveAnimalFriends`
→ `P2GameInfoSingle.SendPlayerLevelTransition`
→ `WillPlayerBeDivertedHome` again
→ `SendPlayerTo`

Evidence: `decompiled_functions/Postal2Game/Telepad/Touch.uc`,
`.../Telepad/SaveNearbyPawns.uc`,
`.../P2GameInfoSingle/SendPlayerLevelTransition.uc`,
`.../P2GameInfoSingle/SendPlayerTo.uc`.

### 5.2 Post-travel restore

`P2Player.TravelPostAccept`
→ `P2GameInfoSingle.PostTravel`
→ `BaseMod.ModifyPlayer`
→ `MyPawn.AddDefaultInventory` (unless loading a saved game)
→ `BaseMod.ModifyPlayerInventory`
→ screen `PostTravel` callbacks

Evidence: `decompiled_functions/Postal2Game/P2Player/TravelPostAccept.uc`.

### 5.3 Day transition

`P2GameInfoSingle.SetDay`
→ `TheGameState.NextDay`
→ `Days[current].TakeInventoryFromPlayer`
→ intermediate `Days[i].AddInStartingInventory`
→ `Days[i].TakeInventoryFromPlayer`
→ `SetThisDaysErrandsComplete`
→ `SendPlayerTo`

`IncrementDay` advances `CurrentDay`/`NextDay` without the inventory handoff.

Evidence: `.../P2GameInfoSingle/SetDay.uc`,
`.../P2GameInfoSingle/IncrementDay.uc`,
`.../P2GameInfoSingle/SetDayAtLaunch.uc`.

### 5.4 Player restart and default inventory (reference-only chain)

`GameInfo.RestartPlayer`
→ `Spawn`
→ `Controller.Possess`
→ `Pawn.PossessedBy`
→ `GameInfo.AddDefaultInventory`
→ `BaseMutator.GetDefaultWeapon`
→ `SetPlayerDefaults`

This chain is visible in `ref/v1407-stp/Engine/Classes/GameInfo.uc`,
`Controller.uc`, and `Pawn.uc`. It is **not** present as a decompiled
`RestartPlayer` function in `decompiled_functions/`, so it must be labeled
reference-source evidence, not v5100 decompiled-body evidence.

---

## 6. Governance status

| Dimension | Value | Authority |
|---|---|---|
| Phase 2 closure | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | `analysis/phase2_final_architecture/PHASE2_FINAL_ARCHITECTURE_AND_CLOSURE_REPORT.md` |
| Phase 2 research completeness | `PARTIAL` | same |
| Phase 2D property recovery | `PHASE2D_COMPLETE_WITH_UNRESOLVED_EVIDENCE` | `analysis/phase2d/property_recovery/global_closure/PHASE2D_PROPERTY_RECOVERY_FINAL_CLOSURE.md` |
| Phase 3 WP01 | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | `analysis/phase3/administrative_closure/PHASE3_ADMINISTRATIVE_CLOSURE_RECORD.md` |
| Phase 3 WP02 | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | same |
| Phase 3 WP03 | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | same |
| Phase 3 WP04 | `PARTIAL` | same |
| Closure gates | 9 `PASS`, 1 `PARTIAL` (`G09`), 0 `FAIL`, 0 `NOT_VERIFIABLE` | same |
| GUR-061 | `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed` | `analysis/post_closure/independent_acceptance/GUR-061/GUR_061_INDEPENDENT_ACCEPTANCE.md` |
| GUR-061 acceptance | `PARTIAL`; findings `F-01`, `F-02` remain open | same |
| Phase 3.3 / WP05 | `NOT_AUTHORIZED` | Phase 3 closure record |
| Game runtime / `.usa` access | `NOT_AUTHORIZED` | Phase 3 closure record |

Do not change any of these statuses as a side effect of navigation,
documentation, or code cleanup. Status changes require new evidence and a
separate governance action.

---

## 7. Integrity invariants

1. **Canonical database:** `database/postal2_reverse.sqlite3`, SHA-256
   `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`.
   It matches the protected baseline recorded in the Phase 3 closure.
2. **Decoy database:** `database/postal_reverse.sqlite3` is 0 bytes. Never use
   it as an input.
3. **Sealed evidence:** Integration A/B/C freeze manifests, Phase 3 closure
   packages, and GUR-061 acceptance packages are read-only. Do not rewrite,
   normalize, move, or regenerate them.
4. **Freeze over history:** For Integration A, the freeze manifest
   `analysis/phase2_integration_a/freeze/INTEGRATION_A_FREEZE_SHA256_MANIFEST.sha256`
   is authoritative. The historical
   `.../player_lifecycle_gri_pri_pawn_mutator/14_sha256_manifest.sha256` contains
   repeated placeholder hashes and is not a valid integrity source.
5. **No status inflation:** A downstream report, a navigation document, or a
   new query does not upgrade an unresolved mechanism.
6. **No runtime substitution:** Static evidence is not runtime proof. The
   repository records zero verified runtime outcomes.

---

## 8. Known limitations

- Static, read-only research only; no game execution or save-file inspection.
- `function_calls` is empty; no machine-readable whole-program call graph.
- `functions.function_name` is empty for all 18,965 rows; use `full_path`.
- `functions.source_output_path` uses the stale `/agent_data/...` prefix for
  all 18,965 rows. The files exist under the current root after prefix
  replacement.
- `classes.source_file` is populated only for the 136 Postal2Game classes.
- The `v1407-stp` and `v1407-kizoky` source sets have zero packages, classes, or
  functions in the database. They exist only as reference trees.
- 626 of 1,010 package imports are unresolved.
- 628 DB-only properties remain unresolved after Phase 2D global closure.
- 22 unique open research questions remain in the final architecture register.
- Mermaid rendering is not verified; diagrams are text artifacts.
- Some historical manifests use nonstandard formats and contain stale or
  placeholder entries. See
  [`DATABASE_AND_EVIDENCE_MAP.md`](./DATABASE_AND_EVIDENCE_MAP.md).

---

## 9. Where to go next

| Question | Document |
|---|---|
| What is in each directory? | [`REPOSITORY_DIRECTORY_MAP.md`](./REPOSITORY_DIRECTORY_MAP.md) |
| Which modules/classes matter? | [`CORE_MODULES_CATALOG.md`](./CORE_MODULES_CATALOG.md) |
| How do I run the tools and what depends on what? | [`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md) |
| How do DB rows connect to evidence? | [`DATABASE_AND_EVIDENCE_MAP.md`](./DATABASE_AND_EVIDENCE_MAP.md) |
| How should an AI agent safely work here? | [`AGENT_ONBOARDING.md`](./AGENT_ONBOARDING.md) |

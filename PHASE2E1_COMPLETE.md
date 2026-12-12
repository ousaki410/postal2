## Phase 2E-1 Deliverables Checklist (Completed)

### CSV/JSON/MD artifacts (16 files)
- 01_npc_ai_class_inventory.csv — 374 NPC/AI classes with inheritance chains
- 02_npc_ai_function_inventory.csv — 8628 NPC/AI functions (4364 state-scoped)
- 03_ai_state_machine.csv — 859 states with ref-source cross-check
- 04_npc_lifecycle.csv — 802 functions matching lifecycle keywords
- 05_perception_decision.csv — 952 perception/decision functions
- 06_relationships_social.csv — 876 relationship/social functions
- 07_movement_navigation.csv — 1335 movement/navigation functions
- 08_combat_ai.csv — 2679 combat-domain functions
- 09_damage_death.csv — 943 damage/death functions
- 10_function_evidence.csv — 4781 per-function call evidence records (CONFIRMED/CORROBORATED grades)
- 11_cross_version_comparison.csv — 32 class rows vs v1407-stp/kizoky with overlap counts
- 12_class_hierarchy.json — 374 NPC/AI classes with inheritance structure
- 13_npc_ai_statistics.json — Aggregate counts, domain breakdown, package stats
- 14_unresolved_items.csv — 191 unresolved items (133 no-ref, 49 ref-mismatch, 9 placeholder)
- 15_evidence_index.csv — 1075 traceable evidence records with CONFIRMED/CORROBORATED labels
- 16_confidence_summary.md — Confidence levels, domain distribution, interpretation limits

### 5 Mermaid diagrams (.mmd)
- ai_state_transitions.mmd — Literal GotoStateSave('State') edges from PersonController bodies
- combat_decision_flow.mmd — Observed named-call evidence edges (combat domain)
- damage_death_flow.mmd — Observed named-call evidence edges (damage/death domain)
- controller_pawn_hierarchy.mmd — DB class_inheritance parent→child edges (top-level)
- lifecycle_state_transitions.mmd — Overview of state-transition evidence

### Final report
- npc_ai_final_report.md — 13-section executive summary with method, findings, gaps, reproducibility checklist, and deliverables table

### Evidence standards observed
- Every conclusion classified as CONFIRMED / CORROBORATED / INFERRED / UNKNOWN
- `__NFUN_*` macros never treated as confirmed calls
- Cross-version comparisons use matching priority never promoting to VERIFIED without evidence table entry
- Idempotent pipeline: running twice produces identical output
- Source material read-only; database never modified
# Global Unresolved Evidence Prioritization Report

## 1. Executive Summary
This report establishes the prioritized action plan for all **283 unresolved DB-only property instances** across Batches 01–08 (184 `UNRESOLVED_INHERITANCE_HYPOTHESIS` + 99 `UNEXPLAINED`).

These properties represent candidates for deep C++ native header inspection, bytecode decompilation validation, or future property recovery passes.

## 2. Prioritized Action Matrix

| Priority Tier | Category | Instance Count | Impact / Objective | Recommended Action |
| :---: | :--- | :---: | :--- | :--- |
| **P1 - High** | Key Class Struct Members | 184 | `SceneManager`, `MatObject`, `SubtitleManager`, `HUD` structural properties | Map struct member offset layouts in native headers (`EngineClasses.h`) to verify alignment with DB property offsets |
| **P2 - Medium** | `UNEXPLAINED` Engine Surplus | 99 | Database-only properties in core Engine / Core packages | Cross-reference against Postal 2 v1000 and v1407 C++ headers to check for pruned native variables |
| **P3 - Low** | Legacy Importer Artifacts | 13 | Legacy importer synthetic noise | Retain historical mark (`OLD_IMPORTER_FALSE_POSITIVE`); no action required for UnrealScript reconstruction |

## 3. Class-by-Class Unresolved Summary Top 10

| Class Name | Class ID | UNRESOLVED_INHERITANCE | UNEXPLAINED | Total Unresolved | Primary Root Cause |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **SceneManager** | 1329 | 14 | 0 | 14 | Struct member fields (`Orientation`, `Interpolator`) |
| **MatObject** | 1321 | 9 | 0 | 9 | Struct member fields (`Orientation`) |
| **SubtitleManager** | 1377 | 7 | 0 | 7 | Struct member fields (`PendingSound`, `SubT`, `DispT`) |
| **HUD** | 1306 | 34 | 0 | 34 | Struct member fields |
| **ZoneInfo** | 1276 | 10 | 0 | 10 | Struct member fields |
| **Various Core Classes** | Multi | 31 | 99 | 130 | Pruned C++ native variables & struct arrays |

## 4. Next Steps & Guardrails
- **Mandatory Stop**: Batch 09 remains strictly **UNSTARTED**.
- Read-only integrity of `postal2_reverse.sqlite3` maintained.
- All evidence artifacts archived in `analysis/phase2d/property_recovery/global_audit/`.

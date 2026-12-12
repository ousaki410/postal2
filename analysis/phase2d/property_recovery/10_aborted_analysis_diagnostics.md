# Stage 0 — Aborted Analysis Diagnostics

Date: 2026-11-23
Scope: record of the two aborted Stage 0 audit commands. Evidence only.

---

## 1. Remaining processes

No audit process remains running. Checked with:

```
ps -eo pid,etime,cmd | grep -E 'python3|re_test' | grep -v grep
```

Only unrelated long-lived daemons were present (`blueman-applet`,
`mcp-for-blender`) plus the check command's own shell. Nothing from the
aborted audit survived.

---

## 2. Partial artifact

Exactly one file was produced by the aborted work:

| Path | Size | mtime |
|---|---:|---|
| `analysis/phase2d/property_recovery/.work/ref_index.json` | 343,057 B | 2026-11-23 12:47:54 |

No CSV, no Markdown deliverable, and no other `.work` file exists. The
`property_recovery/` directory contains only `.work/ref_index.json`.

`ref_index.json` is valid and reusable: top-level keys `v1407-stp` (1,508
names) and `v1407-kizoky` (2,319 names), each mapping a class name to a list
of `{pkg, rel}` records.

---

## 3. Last confirmed successful step

The reference index build, at 12:47:54. It enumerated both reference trees
once and completed in approximately **0.4 s** wall time. Everything after
that point failed to produce output.

---

## 4. Missing outputs

None of the required Stage 0 deliverables exist:

```
00_preflight_report.md            01_uncomparable_183_inventory.csv
02_recovery_target_manifest.csv   03_existing_property_coverage.csv
04_database_schema_audit.md       05_preflight_checks.csv
06_stage0_manifest.sha256         07_reference_resolution_audit.csv
08_property_provenance_audit.md   09_uncomparable_source_audit.md
11_var_parser_defect_audit.csv    12_var_parser_defect_summary.md
13_six_class_investigation.csv    14_phase2g_comparison_method_audit.md
```

`10_aborted_analysis_diagnostics.md` (this file) and
`15_single_class_provenance_probe.md` are the only Stage 0 files written.

---

## 5. Database read-only check

The database opens read-only and is intact:

```
mode        : file:...?mode=ro
quick_check : ok
classes     : 2777
properties  : 10354
```

No write, no `PRAGMA journal_mode`, no checkpoint, no WAL/SHM deletion was
performed at any point.

---

## 6. Original input integrity

Re-verified against the baseline captured before any Stage 0 work began.

| Input | sha256 | Status |
|---|---|---|
| `database/postal2_reverse.sqlite3` | `a2180db5…5bb3` | unchanged |
| Phase 2G artifacts (24 CSV + report + `PHASE2G_COMPLETE.md`) | 26 files | all OK |
| Phase 2D tools (10 `.py` + `schema.sql`) | 11 files | all OK |

No original file was modified.

---

## 7. What is confirmed about the aborted scripts

- Both were audit scripts authored for Stage 0, not pre-existing project code.
- Both performed `os.walk` inside a per-class loop and re-read reference
  files for every class, instead of indexing once — an `O(classes × files)`
  pattern. This is an implementation defect in the audit scripts.
- The equivalent indexing work, done once, takes ~0.4 s.
- Neither produced any flushed output file.

---

## 8. What remains unknown

- The exit code, signal, or termination reason of either aborted command.
- Whether the abort was a timeout, an OOM kill, an operator interrupt, or a
  harness-side stream failure.
- The actual wall-clock duration of either run.

No log file captured any of the above. `/tmp` holds only older Phase 2G
logs (`g09`–`g14`).

---

## 9. Unverified claim

**The "12h 42m" runtime figure is unverified and must not be presented as a
confirmed runtime.** No artifact on disk timestamps it. The only anchored
timestamps are `ref_index.json` at 12:47:54 and the recovery check at
13:57:34 — roughly 70 minutes apart. The 12h42m figure cannot be reconciled
with those timestamps from available evidence.

---

## 10. Cause

No cause is asserted. The evidence above is insufficient to distinguish
between a pathological input, a runtime blowup from the `O(classes × files)`
loop, a resource limit, or an operator/harness interruption.

# Stage 0D-2A — Batch 01 Recovery Status

Date: 2026-11-23 19:45 (CST)
Scope: **recovery check only.** No parsing, no repair, no database access beyond read-only integrity
verification, no file deletion or overwrite.

---

## 1. Verdict

Batch 01 was **interrupted before any deliverable was produced**. The only Batch 01 artifact on
disk is the worklist (`14_…`), which is intact. A per-file parse checkpoint exists outside the
project tree at `/tmp/stage0d2a_ckpt.json`, but its contents are **not fit for use** because the
parser it exercised has a confirmed scope defect (§5). No `15_`–`22_` file exists.

Nothing was deleted. Nothing was overwritten.

---

## 2. Process state

| Check | Result |
|---|---|
| Active Batch 01 / parser / importer process | **none** |
| Orphaned `stage0d2a_batch01.py` run | none |
| Importer (`import_properties.py`) executed | **never** |
| SQLite write transaction open | none (WAL size 0) |

`ps` showed only the inspection command itself. No `python3 tools/phase2d/…` process is running.

---

## 3. Artifacts on disk

Expected Batch 01 deliverables and their actual state:

| File | Status |
|---|---|
| `14_stage0d2a_batch01_worklist.csv` | **present, intact** (50 data rows, sha256 `7713a9c8…`) |
| `15_stage0d2a_batch01_statements.csv` | absent |
| `16_stage0d2a_batch01_properties.csv` | absent |
| `17_stage0d2a_batch01_db_reconciliation.csv` | absent |
| `18_stage0d2a_batch01_parser_omissions.csv` | absent |
| `19_stage0d2a_batch01_unparsed.csv` | absent |
| `20_stage0d2a_batch01_report.md` | absent |
| `21_stage0d2a_batch01_validation.csv` | absent |
| `22_stage0d2a_batch01_manifest.sha256` | absent |

No partial CSV or Markdown deliverable was written before the interruption, so there is nothing
half-formed to quarantine.

### The checkpoint

`/tmp/stage0d2a_ckpt.json` — 74 entries, 472,205 bytes, sha256
`45c83f73ebbf107a520a9f220a03bdd9706acc748b5a8ca6700097d2947d0959`, written 17:18:48.

Structure per entry: `source_tree`, `relative_path`, `class_name`, `file_sha256`, `status`,
`statements`. All 74 entries report `status = OK`.

| Metric | Value |
|---|---:|
| Files checkpointed | 74 |
| Statements recorded | 986 |
| Property names recorded | 1,015 |

The checkpoint is **internally consistent but substantively wrong**: it faithfully records what
the defective parser produced, not what the sources declare. See §5.

---

## 4. Integrity

### Baseline comparison

`/tmp/stage0d1_baseline.txt` (20 entries, from Stage 0D-1) re-verified:

| Artifact | Baseline | Now | Result |
|---|---|---|---|
| `database/postal2_reverse.sqlite3` | `a2180db5…` | `a2180db5…` | **unchanged** |
| `tools/phase2d/import_properties.py` | `faa64562…` | `faa64562…` | **unchanged** |
| `tools/phase2d/pilot_var_parser.py` | `06d4b795…` | `06d4b795…` | **unchanged** |
| `ref_index.json` / `ref_index_verified.json` | `00cb860f…` | `00cb860f…` | **unchanged** |
| `db.py`, `import_classes.py`, `build_database.py`, `schema.sql` | — | — | unchanged |
| Phase 2G artifacts (2 files) | — | — | unchanged |
| Stage 0A/0B/0C artifacts (9 files) | — | — | unchanged |

`sha256sum -c 13_stage0d1_manifest.sha256` → **13/13 成功**.

### Database

Opened strictly `mode=ro`. `PRAGMA integrity_check` → `ok`.
`SELECT COUNT(*) FROM properties` → **10,354**. `COUNT(DISTINCT class_id)` → **1,133**.
Both match Stage 0D-1 exactly. No write occurred; the `-wal` file remains 0 bytes.

### Source tree

`find ref -name '*.uc' -newermt '2026-11-23 16:00'` → **0 files**. No `.uc` file was modified.

### Checkpoint hashes vs disk

All **74/74** checkpointed files still hash to the value recorded at read time. The checkpoint
is not stale with respect to the source tree.

---

## 5. Why the checkpoint cannot be trusted

The checkpoint is a faithful log of a defective parse. Measured against an independent
full-scope extraction (class-scope `var` statements up to `defaultproperties`, excluding
brace-nested bodies):

| | Files | Names |
|---|---:|---:|
| Checkpoint matches full-scope truth | **57** | 707 |
| Checkpoint under-records | **17** | 308 recorded vs **892** actual |

17 files lost **584 declared property names**, concentrated in `Actor.uc`, `EasterBunnyController.uc`,
`ShellMenuCW.uc` and `P2EVendingMachineTrigger.uc`. Root cause and evidence are in
`24_parser_scope_defect_evidence.md`; the fix is pinned by
`26_parser_scope_regression_test.py`.

---

## 6. Retainability

| Portion | Retainable? | Basis |
|---|---|---|
| `14_…_worklist.csv` | **YES — keep as-is** | Produced by Stage 0D-1 logic, verified against `04_`/`05_`; independent of the parser defect |
| Checkpoint: **57** files | **CONDITIONALLY YES** | Cached names equal full-scope truth; safe to reuse *after* a parser fix, if re-verified by hash |
| Checkpoint: **17** files | **NO — must be re-parsed** | Truncated; 584 names missing |
| Any 15–22 deliverable | n/a | None exist |

**Recommendation:** treat the checkpoint as a cache of *file reads*, not of *results*. On resume,
re-validate each entry's `file_sha256`, and re-parse the 17 affected files (and ideally all 74)
under the repaired parser. Do not promote the checkpoint into any deliverable.

---

## 7. Infrastructure errors reported

The task brief cited two Cloudflare `502 origin_bad_gateway` responses for
`railways.astana.qzz.io` and a model-stream failure (`Stream ended without finish_reason`,
retry failed after three attempts).

**No local evidence of these errors exists in the project tree.** There is no project log
directory, no HTTP client log, and no crash artifact. The only local traces are:

- `~/.pi/agent/sessions/--agent_data-Projects-postal_rebuilt--/` — session transcripts
  (present, last written 18:24);
- no `*.log` under the project root or under `/tmp` attributable to the batch.

These errors are therefore **reported, not locally corroborated**. They are consistent with the
observed outcome: the batch stopped mid-run with zero deliverables written and a checkpoint last
touched at 17:18. They are recorded here as context, not as a diagnosis.

---

## 8. State summary

| Question | Answer |
|---|---|
| Any process still running? | No |
| Partial CSVs/Markdown written? | No — none exist |
| Worklist unchanged? | Yes (`7713a9c8…`) |
| DB hash changed? | No (`a2180db5…`) |
| Importer hash changed? | No (`faa64562…`) |
| Parser hash changed? | No (`06d4b795…`) |
| Any `.uc` file modified? | No (0) |
| Anything deleted or overwritten? | No |
| Batch 01 complete? | **No — and it must not be declared complete** |

---

## 9. Next step (awaiting review)

The parser defect is a hard blocker for every remaining Stage 0D-2 batch, not just Batch 01:
it affects 3,814 of 3,832 corpus files (§`24_`, §`25_`). Repairing it is out of scope for this
task. Recommended order after review:

1. review `24_` (defect) and `25_` (encoding + count reconciliation);
2. apply the boundary fix behind `26_` regression test, and re-validate Stage 0C-1/0C-2;
3. re-run Batch 01 from the intact worklist.

**No repair, no Batch 01 continuation, no database change, no Phase 3 has been performed.**

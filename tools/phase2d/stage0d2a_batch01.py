#!/usr/bin/env python3
"""Stage 0D-2A Batch 01 runner.

Reads each unique source file exactly once, hashes it before parsing, and
checkpoints results to a JSON file so the batch is resumable.

Reuses the Stage 0C-1 validated parser (pilot_var_parser) unmodified.
Never imports or executes tools/phase2d/import_properties.py.
"""
import csv, hashlib, json, os, sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = os.path.join(ROOT, "analysis/phase2d/property_recovery/stage0d")
sys.path.insert(0, os.path.join(ROOT, "tools/phase2d"))
import pilot_var_parser as P

CKPT = "/tmp/stage0d2a_ckpt.json"


def sha256_of(path):
    h = hashlib.sha256()
    with open(path, "rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def main():
    wl = list(csv.DictReader(open(os.path.join(OUT, "14_stage0d2a_batch01_worklist.csv"))))

    # deterministic unique worklist: (tree, rel) -> owning class_name
    files = {}
    for r in wl:
        for tree, col in (("stp", "stp_candidate_paths"), ("kizoky", "kizoky_candidate_paths")):
            for rel in json.loads(r[col]):
                key = f"{tree}|{rel}"
                if key in files and files[key] != r["class_name"]:
                    raise SystemExit(f"AMBIGUOUS shared path {key}: {files[key]} vs {r['class_name']}")
                files[key] = r["class_name"]
    ordered = sorted(files)

    done = {}
    if os.path.exists(CKPT):
        done = json.load(open(CKPT))

    for key in ordered:
        tree, rel = key.split("|", 1)
        full = os.path.join(ROOT, "ref", "v1407-" + tree, rel)
        cur = sha256_of(full)
        prev = done.get(key)
        if prev and prev.get("file_sha256") == cur and prev.get("status") == "OK":
            continue                                     # resumable: hash still matches
        recs = P.analyse_file(tree, rel, files[key])
        done[key] = {
            "source_tree": tree, "relative_path": rel, "class_name": files[key],
            "file_sha256": cur, "status": "OK",
            "statements": recs,
        }
        json.dump(done, open(CKPT, "w"), indent=1)        # checkpoint after each file

    print(f"files processed: {len(done)}")
    tot = sum(len(v["statements"]) for v in done.values())
    names = sum(len(s["names"]) for v in done.values() for s in v["statements"])
    unp = sum(1 for v in done.values() for s in v["statements"] if s["status"] != "PARSED")
    print(f"statements: {tot}  names: {names}  unparsed: {unp}")
    for k in ordered:
        v = done[k]
        n = len(v["statements"])
        if n:
            print(f"  {v['source_tree']:7} {v['class_name']:34} stmts={n:3} "
                  f"names={sum(len(s['names']) for s in v['statements']):4}  {v['relative_path']}")


if __name__ == "__main__":
    main()

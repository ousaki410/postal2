#!/usr/bin/env python3
"""
Phase 2A-3: P2GameInfoSingle Function Extraction
Batch decompile all functions of Postal2Game.P2GameInfoSingle using UELib CLI.
Each function is extracted individually with full error handling.
Quoting handling: manifest contains trailing apostrophe from UELib list output;
we strip it before invoking CLI.
"""

import json
import subprocess
import sys
import os
import time
from pathlib import Path

# Configuration
CLI = "/home/wxm/uelib/CLI/bin/Release/net8.0/Eliot.UELib.CLI"
PKG = "/agent_data/Projects/postal_rebuilt/game/POSTAL 2/System/Postal2Game.u"
MANIFEST = "analysis/phase2a/function_manifest.json"
OUT_DIR = "decompiled_functions/Postal2Game/P2GameInfoSingle"
LOG_FILE = "analysis/phase2a/extraction_log.jsonl"
ERR_FILE = "analysis/phase2a/extraction_errors.log"
TIMEOUT = 60  # seconds per function

# Strip trailing apostrophe that UELib list output adds
def clean_path(p: str) -> str:
    """Remove trailing apostrophe added by UELib's obj list output."""
    while p.endswith("'"):
        p = p[:-1]
    return p

def build_cmd(full_path: str) -> list[str]:
    # UELib CLI takes args[1] as ONE string and splits it on spaces.
    # Passing separate argv entries would truncate the command to just "obj".
    return [
        CLI,
        PKG,
        f"obj decompile {full_path}"
    ]

# status labels
def classify_exit(rc: int) -> str:
    if rc == 0:
        return "OK"
    elif rc == 134:
        return "CRASH"
    elif rc == 137:
        return "SIGKILL"
    elif rc == 139:
        return "SIGSEGV"
    else:
        return f"EXIT{rc}"

# check if stdout has meaningful content beyond UELib header
def is_meaningful_output(stdout: str) -> bool:
    lines = stdout.strip().splitlines()
    content_lines = [l for l in lines if not (
        l.startswith("Package Version:") or
        l.startswith("Build:") or
        l.startswith("Branch:") or
        l.startswith("Package Flags:") or
        l.startswith("Names Count:") or
        l.startswith("GUID:") or
        l.startswith("Generations Count:") or
        l.startswith("Performing command:")
    )]
    content = "\n".join(content_lines).strip()
    return len(content) > 0

# analyze output for function presence, body, control flow, etc.
def analyze_output(stdout: str) -> dict:
    lines = stdout.strip().splitlines()
    # Remove header lines
    content_lines = [l for l in lines if not (
        l.startswith("Package Version:") or
        l.startswith("Build:") or
        l.startswith("Branch:") or
        l.startswith("Package Flags:") or
        l.startswith("Names Count:") or
        l.startswith("GUID:") or
        l.startswith("Generations Count:") or
        l.startswith("Performing command:")
    )]
    content = "\n".join(content_lines)

    return {
        "has_function_decl": any(l.strip().startswith("function ") or
                                 l.strip().startswith("exec function ") or
                                 l.strip().startswith("event ") for l in content_lines),
        "has_function_body": any(l.strip().startswith("{") or "End:0x" in l for l in content_lines),
        "has_control_flow": any(kw in content for kw in ["if", "else", "for", "while", "goto", "switch", "return", "break", "continue"]),
        "has_bytecode_offsets": any("End:0x" in l for l in content_lines),
        "has_warnings": any("Couldn't acquire" in l or "PropertyTag value size error" in l for l in content_lines),
        "only_placeholder": content.strip() == "function ();" or content.strip() == "function ();\n",
        "content_bytes": len(content)
    }

def main():
    # Load manifest
    with open(MANIFEST, encoding='utf-8') as f:
        all_entries = json.load(f)
    
    # Filter P2GameInfoSingle functions and clean paths
    functions = []
    for e in all_entries:
        if e['package'] == 'Postal2Game' and e['class'] == 'P2GameInfoSingle':
            # Clean trailing apostrophes from full_path and function_name
            clean_full = clean_path(e['full_path'])
            clean_func = e['function'].rstrip("'")
            functions.append({
                "full_path": clean_full,
                "function_name": clean_func,
                "state_scope": e['state'] if e['is_state_scoped'] else None
            })
    print(f"Found {len(functions)} functions for Postal2Game.P2GameInfoSingle")
    
    # Prepare output directory
    Path(OUT_DIR).mkdir(parents=True, exist_ok=True)
    Path(LOG_FILE).parent.mkdir(parents=True, exist_ok=True)
    Path(ERR_FILE).parent.mkdir(parents=True, exist_ok=True)
    
    # Clear logs
    open(LOG_FILE, 'w').close()
    open(ERR_FILE, 'w').close()
    
    stats = {
        "total": len(functions),
        "attempted": 0,
        "success_nonempty": 0,
        "full_body": 0,
        "control_flow": 0,
        "empty_output": 0,
        "crash": 0,
        "other_fail": 0,
        "bytes_total": 0,
        "time_total": 0.0
    }
    
    with open(LOG_FILE, 'a', encoding='utf-8') as log_f, \
         open(ERR_FILE, 'a', encoding='utf-8') as err_f:
        
        for i, entry in enumerate(functions, 1):
            full_path = entry['full_path']
            func_name = entry['function_name']
            state_scope = entry['state_scope']
            
            # Build output filename
            if state_scope:
                out_name = f"{state_scope}.{func_name}.uc"
            else:
                out_name = f"{func_name}.uc"
            out_path = Path(OUT_DIR) / out_name
            
            # Skip if already successfully extracted (non-zero file)
            if out_path.exists() and out_path.stat().st_size > 0:
                print(f"[{i}/{len(functions)}] SKIP {out_name} (exists)")
                continue
            
            cmd = build_cmd(full_path)
            cmd_str = " ".join(cmd)
            print(f"[{i}/{len(functions)}] {func_name} ...", end=" ", flush=True)
            
            start = time.time()
            try:
                result = subprocess.run(
                    cmd,
                    capture_output=True,
                    text=True,
                    timeout=TIMEOUT,
                    stdin=subprocess.DEVNULL
                )
                elapsed = time.time() - start
                rc = result.returncode
                stdout = result.stdout
                stderr = result.stderr
            except subprocess.TimeoutExpired:
                elapsed = TIMEOUT
                rc = 124
                stdout = ""
                stderr = "TIMEOUT"
            
            status = classify_exit(rc)
            stdout_bytes = len(stdout)
            stderr_bytes = len(stderr)
            
            # Analyze output quality
            analysis = analyze_output(stdout)
            
            # Log entry
            log_entry = {
                "full_path": full_path,  # keep original with quote for reference
                "function_name": func_name,
                "state_scope": state_scope,
                "command": cmd_str,
                "exit_code": rc,
                "status": status,
                "stdout_bytes": stdout_bytes,
                "stderr_bytes": stderr_bytes,
                "elapsed_seconds": round(elapsed, 3),
                "analysis": analysis
            }
            log_f.write(json.dumps(log_entry, ensure_ascii=False) + "\n")
            
            # Update stats
            stats["attempted"] += 1
            stats["bytes_total"] += stdout_bytes
            stats["time_total"] += elapsed
            
            if rc == 0:
                # Write output file
                with open(out_path, 'w', encoding='utf-8', errors='replace') as out_f:
                    out_f.write(stdout)
                
                if analysis["content_bytes"] > 0:
                    stats["success_nonempty"] += 1
                else:
                    stats["empty_output"] += 1
                
                if analysis["has_function_body"]:
                    stats["full_body"] += 1
                if analysis["has_control_flow"]:
                    stats["control_flow"] += 1
                
                print(f"OK ({elapsed:.2f}s, {stdout_bytes}B)")
                
            elif rc == 134:
                stats["crash"] += 1
                err_f.write(f"CRASH|{full_path}|{func_name}|exit134|UELib internal error\n")
                print(f"CRASH ({elapsed:.2f}s)")
            elif rc == 137:
                stats["other_fail"] += 1
                err_f.write(f"SIGKILL|{full_path}|{func_name}|exit137\n")
                print(f"SIGKILL ({elapsed:.2f}s)")
            elif rc == 139:
                stats["other_fail"] += 1
                err_f.write(f"SIGSEGV|{full_path}|{func_name}|exit139\n")
                print(f"SIGSEGV ({elapsed:.2f}s)")
            else:
                stats["other_fail"] += 1
                err_f.write(f"EXIT{rc}|{full_path}|{func_name}|stderr={stderr[:100]}\n")
                print(f"EXIT{rc} ({elapsed:.2f}s)")
    
    # Summary
    avg_time = stats["time_total"] / stats["attempted"] if stats["attempted"] > 0 else 0
    print("\n=== Extraction Summary ===")
    for k, v in stats.items():
        print(f"  {k}: {v}")
    print(f"  avg_time_per_func: {avg_time:.3f}s")
    
    return stats

if __name__ == "__main__":
    main()
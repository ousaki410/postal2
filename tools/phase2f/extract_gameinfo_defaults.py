#!/usr/bin/env python3
"""Extract GameInfo URL defaults from the shipped v5100 .u packages.

READ-ONLY. These defaults are the authoritative day->map mapping: the values
the shipped build actually ships, rather than values inferred from a reference
tree or from a property name.

Discovery is mechanical: list every class in the travel-related packages, then
probe the URL-ish properties on each. A property that is not overridden is
reported as absent, never defaulted, because UELib only exposes
explicitly-serialised properties.
"""
import json
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SYS = os.path.join(ROOT, 'game', 'POSTAL 2', 'System')
WORK = os.path.join(ROOT, 'analysis', 'phase2f', 'world_level', '.work')
CLI = '/home/wxm/uelib/CLI/bin/Release/net8.0/Eliot.UELib.CLI.dll'

PACKAGES = ['GameTypes.u', 'Postal2Game.u', 'MoreGame.u', 'FPSGame.u',
            'MultiBase.u', 'MultiGame.u', 'Postal2Extras.u']
PROPS = ['StartFirstDayURL', 'StartNextDayURL', 'FinishedDayURL', 'JailURL',
         'IntroURL', 'MainMenuURL', 'SundayURL', 'StartupURL', 'EndGameURL',
         'MapScreenClassName', 'StartDayURL']


def run(pkg, cmds):
    p = subprocess.run(['dotnet', CLI, pkg], input='\n'.join(cmds) + '\n',
                       capture_output=True, text=True, timeout=600, cwd=SYS)
    return p.stdout.splitlines()


def parse(lines):
    out, cur = {}, None
    for ln in lines:
        if ln.startswith('Performing command:'):
            cur = ln.split("'")[1] if "'" in ln else None
            out[cur] = []
        elif cur is not None:
            out[cur].append(ln)
    return out


def classes_in(pkg):
    """List the classes a package defines.

    `obj list <Class>` filters on the object's meta-class name and returns
    nothing for these packages, so the full object listing is used and the
    `Class'...'` lines are selected here instead.
    """
    res = parse(run(pkg, ['obj list']))
    names = []
    for ln in res.get('obj list', []):
        ln = ln.strip()
        if not ln.startswith("Class'"):
            continue
        path = ln.split("'")[1]
        names.append(path.rsplit('.', 1)[-1])
    return names


def main():
    os.makedirs(WORK, exist_ok=True)
    out = {}
    for pkg in PACKAGES:
        if not os.path.isfile(os.path.join(SYS, pkg)):
            out[pkg] = {'error': 'package file absent'}
            continue
        cls = classes_in(pkg)
        cmds = [f'obj get {c} {p}' for c in cls for p in PROPS]
        res = parse(run(pkg, cmds))
        pkgout = {}
        for c in cls:
            vals = {}
            for p in PROPS:
                lines = res.get(f'obj get {c} {p}', [])
                v = None
                for ln in lines:
                    s = ln.strip()
                    if not s:
                        continue
                    if 'has no property' in s or s.startswith("Couldn't find"):
                        v = None
                        break
                    v = s.strip('"')
                    break
                if v:
                    vals[p] = v
            if vals:
                pkgout[c] = vals
        out[pkg] = {'class_count': len(cls), 'defaults': pkgout}
        print(f'  {pkg}: {len(cls)} classes, {len(pkgout)} with URL-ish defaults')
    path = os.path.join(WORK, 'gameinfo_url_defaults.json')
    with open(path, 'w', encoding='utf-8', newline='\n') as fh:
        json.dump(out, fh, indent=1, sort_keys=True)
        fh.write('\n')
    print('wrote', path)


if __name__ == '__main__':
    main()

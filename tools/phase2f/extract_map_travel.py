#!/usr/bin/env python3
"""Phase 2F-2: extract travel-actor instances from the shipped v5100 maps.

READ-ONLY. Opens each .fuk with UELib (which memory-maps the package for
reading only) and records, for every Telepad / Linkpad / Telemarketer actor:

  - the actor name,
  - the travel URL, when the actor actually overrides one,
  - the tag used as an arrival anchor.

The URL property is the only authoritative statement of where a pad sends the
player. It is deliberately reported as present/absent per actor rather than
defaulted: an actor that does not override URL inherits the engine default
(empty), which means "not a travel source", and inferring a destination for it
would be fabrication.

Output: analysis/phase2f/world_level/.work/map_travel_actors.json
"""
import json
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
MAPS = os.path.join(ROOT, 'game', 'POSTAL 2', 'Maps')
WORK = os.path.join(ROOT, 'analysis', 'phase2f', 'world_level', '.work')
CLI = '/home/wxm/uelib/CLI/bin/Release/net8.0/Eliot.UELib.CLI.dll'

CLASSES = ['Telepad', 'Linkpad', 'Telemarketer']
# Properties worth probing. Each is attempted independently; absence is
# recorded, not defaulted.
PROPS = ['URL', 'Tag', 'bEnabled', 'bRealLevelExit', 'TravelRadius',
         'LinkpadTag', 'TelemarketerTag', 'bStatic']


def run_queries(mapfile, commands):
    """Feed a batch of commands to one package load; return stdout lines.

    The CLI resolves the package path relative to the current working
    directory, so it must be run from the Maps directory.
    """
    proc = subprocess.run(
        ['dotnet', CLI, mapfile],
        input='\n'.join(commands) + '\n',
        capture_output=True, text=True, timeout=300, cwd=MAPS)
    return proc.stdout.splitlines()


def parse(stdout):
    """Split the CLI transcript into per-command result lines."""
    out = {}
    cur = None
    for line in stdout:
        if line.startswith('Performing command:'):
            cur = line.split("'")[1] if "'" in line else None
            out[cur] = []
        elif cur is not None:
            out[cur].append(line)
    return out


def extract(mapfile):
    listing = run_queries(mapfile, [f'obj list {c}' for c in CLASSES])
    lists = parse(listing)
    actors = []
    for cls in CLASSES:
        for line in lists.get(f'obj list {cls}', []):
            line = line.strip()
            if not line or "'" not in line:
                continue
            # Format: Telepad'Brewery.Telepad1'
            path = line.split("'")[1]
            group, _, name = path.partition('.')
            actors.append({'cls': cls, 'group': group, 'name': name,
                           'path': path})
    if not actors:
        return actors
    cmds = []
    for a in actors:
        for p in PROPS:
            cmds.append(f"obj get {a['name']} {p}")
    res = parse(run_queries(mapfile, cmds))
    for a in actors:
        a['props'] = {}
        for p in PROPS:
            lines = res.get(f"obj get {a['name']} {p}", [])
            val = None
            for line in lines:
                s = line.strip()
                if not s:
                    continue
                if s.startswith("Object '") and 'has no property' in s:
                    val = None
                    break
                val = s
                break
            a['props'][p] = val
    return actors


def main():
    os.makedirs(WORK, exist_ok=True)
    maps = sorted(f for f in os.listdir(MAPS) if f.lower().endswith('.fuk'))
    out = {}
    for m in maps:
        try:
            out[m] = extract(m)
        except Exception as exc:                       # noqa: BLE001
            out[m] = {'error': str(exc)}
            print(f'  ! {m}: {exc}', file=sys.stderr)
        n = len(out[m]) if isinstance(out[m], list) else 0
        if n:
            print(f'  {m}: {n} travel actors')
    path = os.path.join(WORK, 'map_travel_actors.json')
    with open(path, 'w', encoding='utf-8', newline='\n') as fh:
        json.dump(out, fh, indent=1, sort_keys=True)
        fh.write('\n')
    total = sum(len(v) for v in out.values() if isinstance(v, list))
    withurl = sum(1 for v in out.values() if isinstance(v, list)
                  for a in v if a['props'].get('URL'))
    print(f'wrote {path}: {len(out)} maps, {total} travel actors, '
          f'{withurl} with a URL')


if __name__ == '__main__':
    main()

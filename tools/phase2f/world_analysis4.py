#!/usr/bin/env python3
"""Phase 2F-2 part 4: shipped GameInfo URL defaults (authoritative day->map).

These values come from the shipped v5100 packages via UELib, so they are what
the build actually contains rather than what a reference tree or a property
name suggests. They are the strongest destination evidence in the phase for
day progression, and they are deliberately kept separate from the map-actor
URLs (deliverable 04), which are level-to-level pad links.
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2f.world_analysis import db, WORK          # noqa: E402
from tools.phase2f.world_common import (                    # noqa: E402
    ROOT, CONFIRMED, INFERRED, UNKNOWN, write_csv, read_csv,
    map_exists, parse_level_name, url_tag,
)

# Which GameInfo subclass actually runs the retail single-player campaign.
# Established from the inheritance chain plus the defaults each one ships; the
# label is recorded so the reader can disagree with it.
GAMEINFO_ROLE = {
    'GameSinglePlayer': 'RETAIL_SINGLE_PLAYER',
    'AWGameSP': 'APOCALYPSE_WEEKEND',
    'GameSinglePlayerDemo': 'DEMO',
    'EmptyGameInfo': 'TEST_OR_EMPTY',
    'P2GameInfo': 'BASE_CLASS',
    'P2GameInfoSingle': 'BASE_CLASS',
}


def d19():
    path = os.path.join(WORK, 'gameinfo_url_defaults.json')
    if not os.path.isfile(path):
        return []
    with open(path, encoding='utf-8') as fh:
        data = json.load(fh)
    rows = []
    for pkg, info in sorted(data.items()):
        for cls, props in sorted(info.get('defaults', {}).items()):
            cid = ''
            parent = ''
            for c in db._ids_by_name(cls):
                if db.pkg_of(c) == pkg.replace('.u', ''):
                    cid = c
                    parent = db.id2name.get(db.parent_of.get(c, -1), '')
                    break
            for prop, val in sorted(props.items()):
                if 'URL' not in prop and prop != 'MapScreenClassName':
                    continue
                level = parse_level_name(val)
                target = map_exists(level) if level else None
                tag = url_tag(val) if '#' in val else ''
                if prop == 'MapScreenClassName':
                    kind = 'UI_CLASS'
                elif '#' in val:
                    kind = 'LEVEL_WITH_ARRIVAL_TAG'
                else:
                    kind = 'LEVEL'
                rows.append([
                    pkg.replace('.u', ''), cls, cid,
                    GAMEINFO_ROLE.get(cls, 'OTHER'), prop, val, level,
                    target or '', tag, kind,
                    'CONFIRMED' if target else
                    ('INFERRED' if kind == 'UI_CLASS' else UNKNOWN),
                ])
    rows.sort(key=lambda r: (r[0], r[1], r[4]))
    write_csv('19_gameinfo_url_defaults.csv',
              ['package', 'class_name', 'class_id', 'gameinfo_role',
               'property', 'default_value', 'level_name', 'resolved_map_file',
               'arrival_tag', 'value_kind', 'confidence'], rows)
    return rows

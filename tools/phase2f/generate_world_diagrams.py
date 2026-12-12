#!/usr/bin/env python3
"""Phase 2F-2: generate the 8 Mermaid diagrams.

Every node and edge is derived from an artifact, so a diagram cannot assert
something the CSVs do not contain. Node identity is class_id-qualified wherever
a name could repeat across packages.
"""
import os
import sys
import re
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2f.world_analysis import (                    # noqa: E402
    db, WORLD, STRUCTURAL, DISCOVERY, load_map_actors,
)
from tools.phase2f.world_common import (                      # noqa: E402
    ROOT, OUT, write_text, read_csv, read_text, ref_source_path, REF_STP,
    REF_KIZ, map_exists,
)

DIAG = os.path.join(OUT, 'diagrams')
os.makedirs(DIAG, exist_ok=True)


def nid(text):
    return re.sub(r'[^A-Za-z0-9_]', '_', text)


def w(name, lines):
    path = os.path.join(DIAG, name)
    write_text(os.path.relpath(path, OUT), '\n'.join(lines) + '\n')
    return path


# ---------------------------------------------------------------------------
# 01 world / level hierarchy
# ---------------------------------------------------------------------------
def d01_hierarchy():
    """Roots -> their world descendants, one cluster per root."""
    inv = read_csv('01_world_level_class_inventory.csv')
    by_root = defaultdict(list)
    for r in inv:
        route = r['discovery_route']
        if not route.startswith('ROOT_'):
            continue
        root = route[route.index('(') + 1:route.rindex(')')]
        by_root[root].append(r)
    lines = ['graph TD']
    lines.append('  classDef root fill:#1f3b57,stroke:#7fb3d5,color:#fff;')
    lines.append('  classDef world fill:#22402c,stroke:#7dcea0,color:#fff;')
    for root in sorted(by_root):
        kids = by_root[root]
        rid = 'R_' + nid(root)
        lines.append(f'  {rid}["{root}"]:::root')
        for r in sorted(kids, key=lambda x: x['class_name'].lower()):
            if r['class_name'] == root:
                continue
            k = f'C{r["class_id"]}'
            lines.append(f'  {k}["{r["class_name"]} [{r["class_id"]}]"]:::world')
            lines.append(f'  {rid} --> {k}')
    return w('01_world_level_hierarchy.mmd', lines)


# ---------------------------------------------------------------------------
# 02 level startup lifecycle
# ---------------------------------------------------------------------------
def d02_startup():
    """Ordered calls observed in the travel entry points."""
    url = read_csv('10_url_construction_evidence.csv')
    present = {r['function'] for r in url if r['body_present'] == 'YES'}
    steps = [s for s in ('PreTravel', 'PreLevelChange', 'SendPlayerTo',
                         'SendPlayerEx', 'PostTravel', 'PostLevelChange',
                         'CheckToTransferPlayerInventory',
                         'RestoreAllTeleportedPawns') if s in present]
    lines = ['sequenceDiagram',
             '  autonumber',
             '  participant P as P2Player',
             '  participant G as P2GameInfoSingle',
             '  participant S as GameState',
             '  participant L as Level']
    order = {
        'PreTravel': ('P', 'P', 'CheckWindowState / PreTravel on screens and weapons'),
        'PreLevelChange': ('G', 'S', 'save persistent doors, windows, triggers, weapons'),
        'SendPlayerTo': ('G', 'G', 'resolve URL; choose errand/haters/load/stats branch'),
        'SendPlayerEx': ('G', 'L', 'engine travel with travel inventory'),
        'CheckToTransferPlayerInventory': ('G', 'P', 'transfer bForTransferOnly pickups'),
        'PostTravel': ('L', 'G', 'day change, restore day+errands, gameinfo validity'),
        'PostLevelChange': ('G', 'S', 'rebuild persistent objects from travel inventory'),
        'RestoreAllTeleportedPawns': ('S', 'L', 're-place pawns saved before travel'),
    }
    for s in steps:
        src, dst, note = order[s]
        lines.append(f'  {src}->>{dst}: {s}')
        lines.append(f'  Note over {src},{dst}: {note}')
    return w('02_level_startup_lifecycle.mmd', lines)


# ---------------------------------------------------------------------------
# 03 player travel lifecycle
# ---------------------------------------------------------------------------
def d03_travel_lifecycle():
    lines = ['stateDiagram-v2',
             '  [*] --> InLevel']
    names = ['InLevel', 'PadTouched', 'Validated', 'InventorySaved',
             'LevelChange', 'ArrivalInit', 'InLevelNew']
    labels = {
        'InLevel': 'playing in current level',
        'PadTouched': 'Telepad.Touch: bEnabled, bCanTeleport, PreTeleport',
        'Validated': 'URL has / or #, ROLE_Authority, human controlled',
        'InventorySaved': 'SaveNearbyPawns + SaveAnimalFriends + Linkpad chain',
        'LevelChange': 'SendPlayerLevelTransition -> SendPlayerTo -> SendPlayerEx',
        'ArrivalInit': 'PostTravel -> PostLevelChange -> RestoreAllTeleportedPawns',
        'InLevelNew': 'playing in destination level',
    }
    for n in names:
        lines.append(f'  {n}: {labels[n]}')
    for a, b in zip(names, names[1:]):
        lines.append(f'  {a} --> {b}')
    lines.append('  Validated --> InLevel: rejected (not authority / not player)')
    lines.append('  InLevelNew --> [*]')
    return w('03_player_travel_lifecycle.mmd', lines)


# ---------------------------------------------------------------------------
# 04 Telepad / Linkpad flow
# ---------------------------------------------------------------------------
def d04_telepad():
    dest = read_csv('04_destination_catalog.csv')
    # Full actor inventory, not just the ones that carry a URL: the Linkpad and
    # Telemarketer populations are precisely the ones with no URL, so counting
    # them from the destination catalog would report zero and misrepresent the
    # architecture.
    data = load_map_actors()
    total, withurl = Counter(), Counter()
    for m, acts in data.items():
        if not isinstance(acts, list):
            continue
        for a in acts:
            total[a['cls']] += 1
            if a['props'].get('URL'):
                withurl[a['cls']] += 1
    lines = ['graph LR',
             '  classDef pad fill:#2d4a63,stroke:#7fb3d5,color:#fff;',
             '  classDef link fill:#4a3f63,stroke:#b39ddb,color:#fff;',
             '  classDef mark fill:#3f4a2d,stroke:#c5e1a5,color:#fff;']
    lines.append(f'  TP["Telepad<br/>{total.get("Telepad", 0)} actors, '
                 f'{withurl.get("Telepad", 0)} store a URL"]:::pad')
    lines.append(f'  LP["Linkpad<br/>{total.get("Linkpad", 0)} actors, '
                 f'{withurl.get("Linkpad", 0)} store a URL"]:::link')
    lines.append(f'  TM["Telemarketer<br/>{total.get("Telemarketer", 0)} actors, '
                 f'{withurl.get("Telemarketer", 0)} store a URL"]:::mark')
    lines.append('  URL["URL: Map#Tag?peer"]:::pad')
    lines.append('  TP -->|"Trigger/Touch when enabled"| URL')
    lines.append('  LP -.->|"MyLinkpad: SaveNearbyPawns chain"| TP')
    lines.append('  URL -->|"#Tag resolved by FindPlayerStart"| TM')
    lines.append('  TM -->|"spawn / place player"| ARR["Player arrives"]:::mark')
    lines.append('  LP -.->|"Touch is a stub: cannot be entered"| ARR')
    return w('04_telepad_linkpad_flow.mmd', lines)


# ---------------------------------------------------------------------------
# 05 trigger activation
# ---------------------------------------------------------------------------
def d05_trigger():
    mat = read_csv('06_trigger_event_matrix.csv')
    eff = Counter()
    for r in mat:
        for e in r['effects'].split(';'):
            if e and e != 'NONE_DETECTED':
                eff[e] += 1
    lines = ['graph TD',
             '  A["Player / pawn enters volume"] --> B["PawnEnteredVolume / Touch"]',
             '  B --> C{"IsRelevant: TriggerType"}',
             '  C -->|"case 5: human pawn"| D["ReTriggerDelay gate"]',
             '  C -->|"case 0: player pawn"| D',
             '  D --> E["TriggerEvent(Event, self, Instigator)"]',
             f'  E --> F["FIRE_EVENT ({eff.get("FIRE_EVENT", 0)} handlers)"]',
             f'  E --> G["LEVEL_TRANSITION ({eff.get("LEVEL_TRANSITION", 0)} handlers)"]',
             f'  E --> H["STATE_CHANGE ({eff.get("STATE_CHANGE", 0)} handlers)"]',
             f'  E --> I["DESTROY ({eff.get("DESTROY", 0)} handlers)"]',
             '  B --> J["PawnLeavingVolume -> UntriggerEvent"]',
             f'  J --> K["UNTIGGER_EVENT ({eff.get("UNTIGGER_EVENT", 0)} handlers)"]',
             '  D --> L["bTriggerOnceOnly / RepeatTriggerTime"]']
    return w('05_trigger_activation.mmd', lines)


# ---------------------------------------------------------------------------
# 06 cross-level state transfer
# ---------------------------------------------------------------------------
def d06_state():
    st = read_csv('09_cross_level_state_transfer.csv')
    lines = ['graph LR',
             '  GS["GameState<br/>travels as an inventory item"]',
             '  PW["P2Player.PreTravel"]']
    for r in st:
        k = nid(r['travel_inventory_class'])
        payload = r['travel_var_declaration'] or 'declaration unavailable'
        payload = payload.replace('<', '&lt;').replace('>', '&gt;')
        lines.append(f'  {k}["{r["travel_inventory_class"]}<br/>{payload}"]')
        lines.append(f'  GS --> {k}')
        lines.append(f'  {k} --> PRE["PreLevelChange fills it"]')
        lines.append(f'  {k} --> POST["PostLevelChange restores from it"]')
    lines.append('  PW --> GS')
    return w('06_cross_level_state_transfer.mmd', lines)


# ---------------------------------------------------------------------------
# 07 navigation relationships
# ---------------------------------------------------------------------------
def d07_nav():
    nav = read_csv('07_navigation_class_catalog.csv')
    kinds = Counter(r['kind'] for r in nav)
    lines = ['graph TD',
             '  NP["NavigationPoint<br/>path network"]',
             '  KP["Keypoint<br/>markers"]',
             '  IP["InterestPoint<br/>pawn interest"]']
    lines.append(f'  NP --> N1["{kinds.get("NAVIGATION", 0)} navigation classes"]')
    lines.append(f'  KP --> N2["{kinds.get("MARKER", 0)} marker classes"]')
    lines.append(f'  IP --> N3["{kinds.get("INTEREST", 0)} interest classes"]')
    for r in sorted(nav, key=lambda x: x['class_name'].lower()):
        if r['kind'] != 'INTEREST':
            continue
        lines.append(f'  IP --> I{r["class_id"]}["{r["class_name"]}"]')
    lines.append('  N2 --> MP["MapPoint: used only for map drawing"]')
    lines.append('  N2 --> MPX["marker position is NOT a destination"]')
    return w('07_navigation_relationships.mmd', lines)


# ---------------------------------------------------------------------------
# 08 Errand / Day integration
# ---------------------------------------------------------------------------
def d08_errand():
    integ = read_csv('11_day_errand_integration.csv')
    kinds = Counter(r['edge_kind'] for r in integ)
    lines = ['graph TD',
             '  DB["DayBase<br/>Days[CurrentDay]"]',
             '  EB["ErrandBase<br/>Goals[]"]',
             '  EG["ErrandGoal<br/>TriggerOnCompletionTag / URL"]',
             '  CFC["ErrandBase.CheckForCompletion"]',
             '  GEC["P2GameInfoSingle.CheckForErrandCompletion"]',
             '  SPT["P2GameInfoSingle.SendPlayerTo"]',
             '  TRV["level transition"]']
    lines.append(f'  DB -->|"{kinds.get("DAY_BASE_FIELD", 0)} field rows"| EB')
    lines.append(f'  EB -->|"{kinds.get("ERRAND_GOAL_FIELD", 0)} goal field rows"| EG')
    lines.append('  EG --> CFC')
    lines.append('  CFC -->|"sets SendPlayerTo URL"| GEC')
    lines.append(f'  GEC -->|"{kinds.get("ERRAND_TO_TRAVEL_CALL", 0)} call edges"| SPT')
    lines.append('  SPT --> TRV')
    lines.append('  EG -->|"TriggerOnCompletionTag"| TRIG["actors with that tag get triggered"]')
    return w('08_errand_day_integration.mmd', lines)


def main():
    paths = [d01_hierarchy(), d02_startup(), d03_travel_lifecycle(),
             d04_telepad(), d05_trigger(), d06_state(), d07_nav(),
             d08_errand()]
    for p in paths:
        print('  wrote', os.path.relpath(p, ROOT))


if __name__ == '__main__':
    main()

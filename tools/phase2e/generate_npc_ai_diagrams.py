#!/usr/bin/env python3
"""Generate evidence-traceable Mermaid diagrams for Phase 2E-1.

Edges show only literal state-change calls or named calls found in decompiled
function bodies. They are not claims about complete runtime execution order.
"""
import os
import re
import sqlite3
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DB_PATH = os.path.join(ROOT, 'database', 'postal2_reverse.sqlite3')
DECOMP = os.path.join(ROOT, 'decompiled_functions')
OUT = os.path.join(ROOT, 'analysis', 'phase2e', 'npc_ai')

LIFECYCLE = re.compile(r'beginplay|prebeginplay|postbeginplay|possess|unpossess|spawn|destroy|restart|respawn|died|killed', re.I)
COMBAT = re.compile(r'attack|shoot|fire|aim|weapon|target|kick|block|melee|reload|ammo|fight', re.I)
DAMAGE = re.compile(r'takedamage|notifytakehit|damage|died|dying|death|killed|health|hurt|pain|injur|corpse|gib|dead', re.I)
KEYWORDS = {'if','else','while','for','foreach','switch','case','default','return','break',
            'continue','goto','state','function','event','local','class','extends','new',
            'delete','static','const','native','final','simulated','latent','singular',
            'reliable','unreliable','iterator','private','protected','public','exec',
            'self','super','global','true','false','none','bool','byte','int','float',
            'string','name','vector','rotator','array','out','optional','coerce','assert',
            'log','warn','error'}


def node_id(s):
    return re.sub(r'[^A-Za-z0-9_]', '_', s)


def class_files(class_name):
    found = []
    if not os.path.isdir(DECOMP):
        return found
    for pkgdir in os.listdir(DECOMP):
        d = os.path.join(DECOMP, pkgdir, class_name)
        if os.path.isdir(d):
            found.extend(os.path.join(d, n) for n in os.listdir(d) if n.endswith('.uc'))
    return sorted(found)


def source_body(path):
    try:
        text = open(path, encoding='utf-8', errors='replace').read()
    except OSError:
        return ''
    # Decompiled exports have metadata before the first UnrealScript declaration.
    m = re.search(r'^\s*(?:(?:native|final|static|simulated|latent|singular|reliable|unreliable|iterator|private|protected|public|event|exec|noexport|const)\s+)*(?:function|event|operator|preoperator|postoperator|state)\b', text, re.M | re.I)
    return text[m.start():] if m else text


def make_named_call_diagram(filename, title, domain_re, classes, db):
    # The edge is a literal named call token from one function body to another
    # function declared for that class. No __NFUN_* token is accepted.
    functions = defaultdict(set)
    for r in db.execute('SELECT c.class_name, f.full_path FROM functions f JOIN classes c USING(class_id)'):
        name = r['full_path'].rsplit('.', 1)[-1]
        if name:
            functions[r['class_name']].add(name)
    edges = Counter()
    for cls in classes:
        declared = functions.get(cls, set())
        for path in class_files(cls):
            stem = os.path.basename(path)[:-3]
            source = re.sub(r'_\d+$', '', stem)
            if not domain_re.search(source):
                continue
            body = source_body(path)
            for m in re.finditer(r'(?<![.\w])([A-Za-z_]\w*)\s*\(', body):
                target = m.group(1)
                if target.startswith('__NFUN_') or target.lower() in KEYWORDS or target not in declared:
                    continue
                if target != source:
                    edges[(cls, source, target)] += 1
    with open(os.path.join(OUT, filename), 'w', encoding='utf-8') as f:
        f.write(f'%% {title}\n')
        f.write('%% Direct named call-token edges found in decompiled bodies; not a complete runtime flow.\n')
        f.write('graph LR\n')
        if not edges:
            f.write('    NoObservedEdges["No qualifying named-call edges found"]\n')
        for (cls, source, target), count in edges.most_common(70):
            srcid = node_id(cls + '_' + source)
            dstid = node_id(cls + '_' + target)
            f.write(f'    {srcid}["{cls}.{source}"] -->|"{count} observed call(s)"| {dstid}["{cls}.{target}"]\n')


def main():
    os.makedirs(OUT, exist_ok=True)
    db = sqlite3.connect(DB_PATH)
    db.row_factory = sqlite3.Row

    # Controller/Pawn parent-child links are direct DB inheritance records.
    rows = db.execute('''SELECT child.class_name AS child, parent.class_name AS parent
                         FROM class_inheritance i
                         JOIN classes child ON child.class_id=i.child_class_id
                         JOIN classes parent ON parent.class_id=i.parent_class_id
                         ORDER BY parent.class_name, child.class_name''').fetchall()
    relevant = {'Controller','AIController','ScriptedController','FPSController','LambController',
                'PersonController','AnimalController','BystanderController','PoliceController',
                'PlayerController','FPSPlayer','Pawn','FPSPawn','P2Pawn','P2MoCapPawn','AnimalPawn'}
    with open(os.path.join(OUT, 'controller_pawn_hierarchy.mmd'), 'w', encoding='utf-8') as f:
        f.write('%% Controller/Pawn hierarchy; edges are class_inheritance records.\n')
        f.write('graph TD\n')
        for r in rows:
            if r['child'] in relevant and r['parent'] in relevant:
                f.write(f'    {node_id(r["parent"])}["{r["parent"]}"] --> {node_id(r["child"])}["{r["child"]}"]\n')

    # Actual state transition targets from literal GotoStateSave('State') calls.
    states = {r['state_name'] for r in db.execute('''SELECT s.state_name FROM states s
               JOIN classes c ON c.class_id=s.class_id WHERE c.class_name='PersonController' ''')}
    transitions = Counter()
    for path in class_files('PersonController'):
        source = os.path.basename(path)[:-3]
        body = source_body(path)
        for target in re.findall(r"\bGotoStateSave\s*\(\s*'([A-Za-z_]\w*)'\s*\)", body):
            if target in states:
                transitions[(source, target)] += 1
    with open(os.path.join(OUT, 'ai_state_transitions.mmd'), 'w', encoding='utf-8') as f:
        f.write('%% PersonController literal GotoStateSave targets from decompiled bodies.\n')
        f.write('%% Source node is the decompiled function export filename; edge does not imply every call executes.\n')
        f.write('graph LR\n')
        if not transitions:
            f.write('    NoObservedTransitions["No literal state transitions found"]\n')
        for (source, target), count in transitions.most_common(100):
            f.write(f'    {node_id(source)}["{source}"] -->|"GotoStateSave x{count}"| {node_id(target)}["{target}"]\n')

    # Lifecycle overview: only the literal transition facts are displayed; the
    # file is explicitly not a fabricated linear lifecycle.
    with open(os.path.join(OUT, 'lifecycle_state_transitions.mmd'), 'w', encoding='utf-8') as f:
        f.write('%% NPC lifecycle evidence overview.\n')
        f.write('%% State-transition edges are literal PersonController GotoStateSave calls.\n')
        f.write('graph LR\n')
        f.write('    DecompiledBodies["PersonController decompiled bodies"] -->|"literal GotoStateSave calls"| StateTargets["Declared state targets"]\n')
        f.write('    SourceScope["Source scope: PersonController; not full NPC lifecycle"] -.-> DecompiledBodies\n')

    make_named_call_diagram('combat_decision_flow.mmd',
        'Combat-related named-call evidence', COMBAT,
        ['PersonController','LambController','AnimalController','PoliceController','BystanderController'], db)
    make_named_call_diagram('damage_death_flow.mmd',
        'Damage/death-related named-call evidence', DAMAGE,
        ['PersonController','LambController','AnimalController','PoliceController','BystanderController'], db)

    db.close()
    print('Wrote 5 evidence-traceable Mermaid diagrams to', OUT)


if __name__ == '__main__':
    main()

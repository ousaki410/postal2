#!/usr/bin/env python3
"""Phase 2G step 5: item use and consumption classification.

Each inventory class is classified by what its own code does when it is used:
decrement a quantity, destroy itself, transfer to another actor, or nothing at
all. The classification is derived from the decompiled bodies of the use-path
functions, not from the class name.

Outputs: 05_consumption_classification.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

# Use-path functions in priority order. State-scoped bodies are included by
# their bare function name; DecompIndex.find resolves the state prefix.
USE_FUNCS = ['Activate', 'EatIt', 'DrinkIt', 'UseIt', 'Used', 'UsedUp', 'Use',
             'Eat', 'Drink', 'QuickHealth', 'ReduceAmount', 'Deactivate']
# Consumption is reached through these.
CONSUME_CALLS = ['UsedUp', 'ReduceAmount', 'Destroy', 'ConsumeItem']


def classify_use(body, has_reduce, has_usedup):
    """Derive use-path facts from the body of the use function.

    Returns (decrement, destroy_reachable, flags). The two outcomes are kept
    SEPARATE on purpose: nearly every POSTAL 2 item inherits the same
    `ReduceAmount -> UsedUp` machinery from P2PowerupInv, so reporting
    "destroyed on use" for all of them would overstate the evidence. What the
    code actually establishes is (a) whether use reduces the quantity, and
    (b) whether a destroy path is reachable once the quantity reaches zero.
    """
    if not body:
        return '', '', []
    flags = []
    if re.search(r'ReduceAmount\s*\(', body):
        flags.append('calls_reduce_amount')
    if re.search(r'UsedUp\s*\(', body):
        flags.append('calls_usedup')
    if re.search(r'__NFUN_279__|Destroy\s*\(', body):
        flags.append('calls_destroy')
    if re.search(r'__NFUN_185__\(Amount', body):
        flags.append('decrements_amount')
    if re.search(r"__NFUN_113__\('Activated'\)", body):
        flags.append('enters_activated_state')
    if re.search(r'bSold\s*=\s*true', body):
        flags.append('sells_to_interest')
    if re.search(r'AcceptItem\s*\(', body):
        flags.append('calls_accept_item')
    if re.search(r'TransferOwnership\s*\(', body):
        flags.append('transfers_ownership')
    if re.search(r'ReceiveLocalizedMessage', body):
        flags.append('emits_message')
    if re.search(r'CheckForErrandCompletion', body):
        flags.append('errand_hook')

    # Does use reduce the quantity?
    if ('decrements_amount' in flags or 'calls_reduce_amount' in flags
            or has_reduce):
        decrement = 'YES'
    else:
        decrement = 'NO'

    # Is a destroy path reachable? ReduceAmount calls UsedUp when the amount
    # drops to zero (or below), and UsedUp destroys. `has_usedup` therefore
    # means "reachable once exhausted", not "destroyed immediately".
    if 'calls_usedup' in flags or 'calls_destroy' in flags:
        destroy = 'IMMEDIATE'
    elif has_usedup and decrement == 'YES':
        destroy = 'WHEN_EXHAUSTED'
    elif has_usedup:
        destroy = 'REACHABLE'
    else:
        destroy = 'NO'

    return decrement, destroy, flags


def main():
    import json
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    with open(C.work_path('class_catalog.json'), encoding='utf-8') as fh:
        catalog = json.load(fh)

    rows = []
    for r in catalog['structural']:
        if r['gameplay_role'] != 'GAMEPLAY':
            continue
        cid = int(r['class_id'])
        name = r['class_name']
        pkg = r['package']
        pkg_id = db.cls_pkg.get(cid)
        chain = r['inheritance_chain'].split(' < ')

        # Find the most specific implementation of the use path.
        use_fn = use_path = ''
        for fn in USE_FUNCS:
            p = di.find(pkg_id, name, fn)
            if p:
                use_fn, use_path = fn, p
                break
        use_owner = name if use_path else ''
        if not use_path:
            for anc in chain[1:]:
                ids = db.ids_by_name(anc)
                if not ids:
                    continue
                for fn in USE_FUNCS:
                    p = di.find(db.cls_pkg.get(ids[0]), anc, fn)
                    if p:
                        use_fn, use_path, use_owner = fn, p, anc
                        break
                if use_path:
                    break

        body = C.body_without_header(C.read_text(use_path)) if use_path else ''

        # Resolve ReduceAmount / UsedUp to whichever class actually implements
        # them, so a class that inherits the whole use path gets the same
        # outcome as the class that defines it.
        def resolves(fn):
            if di.find(pkg_id, name, fn):
                return True
            for anc in chain[1:]:
                ids = db.ids_by_name(anc)
                if ids and di.find(db.cls_pkg.get(ids[0]), anc, fn):
                    return True
            return False

        own_reduce = resolves('ReduceAmount')
        own_usedup = resolves('UsedUp')
        decrement, destroy, flags = classify_use(body, own_reduce, own_usedup)

        # Quantity semantics: what happens to the amount on use.
        qty = r['category']
        ls, le = C.source_lines(C.read_text(use_path)) if use_path else ('', '')

        # The amount removed per use, if the code states one literally.
        use_amount = ''
        if body:
            m = re.search(r'ReduceAmount\s*\(\s*([A-Za-z0-9_]+)\s*\)', body)
            if m:
                use_amount = m.group(1)

        rows.append({
            'class_id': cid,
            'class_name': name,
            'package': pkg,
            'category': qty,
            'use_function': use_fn,
            'use_implemented_by': use_owner,
            'implementation': ('OWN' if use_owner == name else
                               'INHERITED' if use_owner else 'NOT_FOUND'),
            'decrements_on_use': decrement,
            'destroy_path': destroy,
            'amount_removed_per_use': use_amount,
            'behaviour_flags': ';'.join(flags),
            'has_own_reduce_amount': 'YES' if own_reduce else 'NO',
            'has_own_usedup': 'YES' if own_usedup else 'NO',            'source_path': os.path.relpath(use_path, C.ROOT) if use_path else '',
            'line_start': ls,
            'line_end': le,
            'confidence': C.CONFIRMED if use_path else C.UNKNOWN,
        })

    rows.sort(key=lambda x: (x['category'], x['class_name'].lower()))
    header = list(rows[0].keys())
    C.write_csv('05_consumption_classification.csv', header,
                [[r[h] for h in header] for r in rows])

    from collections import Counter
    print(f'    classes: {len(rows)}')
    print(f'    decrements_on_use: {dict(Counter(r["decrements_on_use"] for r in rows).most_common())}')
    print(f'    destroy_path: {dict(Counter(r["destroy_path"] for r in rows).most_common())}')
    print(f'    implementation: {dict(Counter(r["implementation"] for r in rows))}')
    db.close()


if __name__ == '__main__':
    main()

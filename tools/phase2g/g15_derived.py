#!/usr/bin/env python3
"""Phase 2G step 15: derived aggregate counts.

Every number quoted in the final report must be findable in an artifact. Most
figures are literal rows in the numbered CSVs, but some are aggregates over
those rows (e.g. how many pickup rows are INHERITED). Those aggregates are
written here, each with the artifact and column it is computed from, so a
reader can recompute any of them.

Output: 23_derived_counts.csv
"""
import os
import sys
from collections import Counter

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C


def main():
    rows = []

    def add(metric, value, source_artifact, source_column, derivation):
        rows.append({'metric': metric, 'value': value,
                     'source_artifact': source_artifact,
                     'source_column': source_column,
                     'derivation': derivation})

    # --- pickup matrix ---------------------------------------------------
    p4 = C.read_csv('04_pickup_lifecycle_matrix.csv')
    impl = Counter(r['implementation'] for r in p4)
    role = Counter(r['lifecycle_role'] for r in p4)
    stages = Counter(r['stage'] for r in p4)
    add('pickup_rows_total', len(p4), '04_pickup_lifecycle_matrix.csv', '*',
        'row count')
    add('pickup_classes', len({r['class_id'] for r in p4}),
        '04_pickup_lifecycle_matrix.csv', 'class_id', 'distinct class_id')
    add('pickup_implementations_inherited', impl.get('INHERITED', 0),
        '04_pickup_lifecycle_matrix.csv', 'implementation',
        "count where implementation='INHERITED'")
    add('pickup_implementations_own', impl.get('OWN', 0),
        '04_pickup_lifecycle_matrix.csv', 'implementation',
        "count where implementation='OWN'")
    add('pickup_implementations_not_found', impl.get('NOT_FOUND', 0),
        '04_pickup_lifecycle_matrix.csv', 'implementation',
        "count where implementation='NOT_FOUND'")
    add('pickup_resolved_implementations',
        impl.get('INHERITED', 0) + impl.get('OWN', 0),
        '04_pickup_lifecycle_matrix.csv', 'implementation',
        "INHERITED + OWN")
    add('pickup_stage_count', len(stages),
        '04_pickup_lifecycle_matrix.csv', 'stage', 'distinct stage values')
    add('pickup_rows_inventory_item', role.get('INVENTORY_ITEM', 0),
        '04_pickup_lifecycle_matrix.csv', 'lifecycle_role',
        "count where lifecycle_role='INVENTORY_ITEM'")
    add('pickup_rows_world_pickup', role.get('WORLD_PICKUP', 0),
        '04_pickup_lifecycle_matrix.csv', 'lifecycle_role',
        "count where lifecycle_role='WORLD_PICKUP'")
    add('pickup_rows_hook_only', role.get('HOOK_ONLY', 0),
        '04_pickup_lifecycle_matrix.csv', 'lifecycle_role',
        "count where lifecycle_role='HOOK_ONLY'")

    # --- consumption -----------------------------------------------------
    c5 = C.read_csv('05_consumption_classification.csv')
    dec = Counter(r['decrements_on_use'] for r in c5)
    des = Counter(r['destroy_path'] for r in c5)
    add('consumption_rows_total', len(c5),
        '05_consumption_classification.csv', '*', 'row count')
    for k, v in dec.items():
        add(f"consumption_decrements_{k or 'blank'}", v,
            '05_consumption_classification.csv', 'decrements_on_use',
            f"count where decrements_on_use={k or 'blank'!r}")
    for k, v in des.items():
        add(f"consumption_destroy_{k or 'blank'}", v,
            '05_consumption_classification.csv', 'destroy_path',
            f"count where destroy_path={k or 'blank'!r}")

    # --- cross-version ---------------------------------------------------
    c14 = C.read_csv('14_cross_version_comparison.csv')
    st = Counter(r['status'] for r in c14)
    md = Counter(r['comparison_mode'] for r in c14)
    add('crossver_rows_total', len(c14),
        '14_cross_version_comparison.csv', '*', 'row count')
    for k, v in st.items():
        add(f'crossver_status_{k}', v, '14_cross_version_comparison.csv',
            'status', f"count where status='{k}'")
    for k, v in md.items():
        add(f'crossver_mode_{k.replace("+", "_")}', v,
            '14_cross_version_comparison.csv', 'comparison_mode',
            f"count where comparison_mode='{k}'")
    add('crossver_v5100_only_coverage_gaps',
        sum(1 for r in c14 if r['status'] == 'V5100_ONLY'
            and 'coverage gap' in r['note']),
        '14_cross_version_comparison.csv', 'note',
        "count where status='V5100_ONLY' and note mentions 'coverage gap'")

    # --- class catalogue -------------------------------------------------
    c1 = C.read_csv('01_inventory_class_inventory.csv')
    route = Counter(r['discovery_route'] for r in c1)
    gr = Counter(r['gameplay_role'] for r in c1)
    structural = [r for r in c1 if r['discovery_route'] == 'ROOT_DESCENDANT']
    add('catalog_rows_total', len(c1), '01_inventory_class_inventory.csv', '*',
        'row count')
    add('catalog_structural_classes', len(structural),
        '01_inventory_class_inventory.csv', 'discovery_route',
        "count where discovery_route='ROOT_DESCENDANT'")
    add('catalog_name_pattern_candidates',
        route.get('NAME_PATTERN_CANDIDATE', 0),
        '01_inventory_class_inventory.csv', 'discovery_route',
        "count where discovery_route='NAME_PATTERN_CANDIDATE'")
    add('catalog_structural_packages',
        len({r['package'] for r in structural}),
        '01_inventory_class_inventory.csv', 'package',
        'distinct package over ROOT_DESCENDANT rows')
    add('catalog_packages_all', len({r['package'] for r in c1}),
        '01_inventory_class_inventory.csv', 'package', 'distinct package')
    add('catalog_gameplay_classes', gr.get('GAMEPLAY', 0),
        '01_inventory_class_inventory.csv', 'gameplay_role',
        "count where gameplay_role='GAMEPLAY'")
    add('catalog_cosmetic_classes', gr.get('COSMETIC', 0),
        '01_inventory_class_inventory.csv', 'gameplay_role',
        "count where gameplay_role='COSMETIC'")

    # --- taxonomy --------------------------------------------------------
    t2 = C.read_csv('02_item_taxonomy.csv')
    qt = Counter(r['quantity_type'] for r in t2)
    add('taxonomy_rows_total', len(t2), '02_item_taxonomy.csv', '*',
        'row count')
    for k, v in qt.items():
        add(f"taxonomy_quantity_{k or 'blank'}", v, '02_item_taxonomy.csv',
            'quantity_type', f"count where quantity_type={k or 'blank'!r}")
    add('taxonomy_with_travel_fields',
        sum(1 for r in t2 if r['travel_fields'].strip()),
        '02_item_taxonomy.csv', 'travel_fields',
        'count where travel_fields is non-empty')
    add('taxonomy_with_economy_props',
        sum(1 for r in t2 if r['economy_props'].strip()),
        '02_item_taxonomy.csv', 'economy_props',
        'count where economy_props is non-empty')
    add('taxonomy_edible_true',
        sum(1 for r in t2 if r['edible'].strip().lower() == 'true'),
        '02_item_taxonomy.csv', 'edible', "count where edible='true'")
    add('taxonomy_auto_activate_true',
        sum(1 for r in t2 if r['auto_activate'].strip().lower() == 'true'),
        '02_item_taxonomy.csv', 'auto_activate',
        "count where auto_activate='true'")

    # --- functions -------------------------------------------------------
    f3 = C.read_csv('03_inventory_function_inventory.csv')
    fam = Counter(r['function_family'] for r in f3)
    add('functions_rows_total', len(f3),
        '03_inventory_function_inventory.csv', '*', 'row count')
    add('functions_state_scoped',
        sum(1 for r in f3 if r['is_state_scoped'] == '1'),
        '03_inventory_function_inventory.csv', 'is_state_scoped',
        "count where is_state_scoped='1'")
    for k, v in fam.most_common():
        add(f'functions_family_{k}', v, '03_inventory_function_inventory.csv',
            'function_family', f"count where function_family='{k}'")

    # --- travel ----------------------------------------------------------
    t10 = C.read_csv('10_travel_save_integration.csv')
    mech = Counter(r['mechanism'] for r in t10)
    add('travel_rows_total', len(t10), '10_travel_save_integration.csv', '*',
        'row count')
    for k, v in mech.items():
        add(f'travel_mechanism_{k}', v, '10_travel_save_integration.csv',
            'mechanism', f"count where mechanism='{k}'")

    # --- database gaps ---------------------------------------------------
    db = C.DB(C.DB_PATH)
    n = lambda q: db.conn.execute(q).fetchone()[0]
    add('db_inventory_classes_without_properties',
        n("""SELECT COUNT(*) FROM classes cl
             WHERE cl.package_id LIKE '%Inventory%'
             AND NOT EXISTS (SELECT 1 FROM properties p
                             WHERE p.class_id = cl.class_id)"""),
        'database/postal2_reverse.sqlite3', 'properties.class_id',
        'Inventory-package classes with no property rows')
    add('db_inventory_package_classes',
        n("""SELECT COUNT(*) FROM classes
             WHERE package_id LIKE '%Inventory%'"""),
        'database/postal2_reverse.sqlite3', 'classes.package_id',
        'classes in Inventory-matching packages')
    add('db_functions_total', n('SELECT COUNT(*) FROM functions'),
        'database/postal2_reverse.sqlite3', 'functions',
        'row count')
    add('db_classes_total', n('SELECT COUNT(*) FROM classes'),
        'database/postal2_reverse.sqlite3', 'classes', 'row count')
    add('db_properties_total', n('SELECT COUNT(*) FROM properties'),
        'database/postal2_reverse.sqlite3', 'properties', 'row count')
    db.close()

    # --- limitations / unresolved / ledger -------------------------------
    add('limitations_count', len(C.read_csv('22_limitations.csv')),
        '22_limitations.csv', '*', 'row count')
    add('unresolved_count', len(C.read_csv('19_unresolved_questions.csv')),
        '19_unresolved_questions.csv', '*', 'row count')
    add('evidence_ledger_claims', len(C.read_csv('16_evidence_ledger.csv')),
        '16_evidence_ledger.csv', '*', 'row count')
    add('validation_checks', len(C.read_csv('18_quality_validation.csv')),
        '18_quality_validation.csv', '*', 'row count')
    add('cross_system_rows',
        len(C.read_csv('21_cross_system_integration.csv')),
        '21_cross_system_integration.csv', '*', 'row count')
    add('npc_inventory_claims', len(C.read_csv('11_npc_inventory.csv')),
        '11_npc_inventory.csv', '*', 'row count')
    add('errand_link_rows', len(C.read_csv('13_errand_inventory_link.csv')),
        '13_errand_inventory_link.csv', '*', 'row count')
    add('weapon_ammo_claims', len(C.read_csv('15_weapon_ammo_integration.csv')),
        '15_weapon_ammo_integration.csv', '*', 'row count')
    add('money_model_claims', len(C.read_csv('06_money_model.csv')),
        '06_money_model.csv', '*', 'row count')
    add('store_transaction_stages', len(C.read_csv('08_store_transactions.csv')),
        '08_store_transactions.csv', '*', 'row count')
    add('price_rows', len(C.read_csv('07_price_table.csv')),
        '07_price_table.csv', '*', 'row count')
    add('atm_theft_rows', len(C.read_csv('09_atm_theft.csv')),
        '09_atm_theft.csv', '*', 'row count')
    add('economy_model_rows', len(C.read_csv('12_economy_data_model.csv')),
        '12_economy_data_model.csv', '*', 'row count')

    C.write_csv('23_derived_counts.csv',
                ['metric', 'value', 'source_artifact', 'source_column',
                 'derivation'],
                [[r['metric'], r['value'], r['source_artifact'],
                  r['source_column'], r['derivation']] for r in rows])
    print(f'    derived metrics: {len(rows)}')


if __name__ == '__main__':
    main()

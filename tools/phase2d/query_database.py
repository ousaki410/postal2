#!/usr/bin/env python3
"""Phase 2D: Query the reverse-engineering database.

Implements all 15+ example queries from the acceptance criteria plus additional lookups.

Run: python3 tools/phase2d/query_database.py [--db path] [--query N] [--search TERM]
"""
import sqlite3
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from db import Database

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DB_PATH = os.path.join(ROOT, "database/postal2_reverse.sqlite3")


def format_row(row, label_map=None):
    """Format a DB row as a dict with optional column labels."""
    if row is None:
        return None
    cols = [desc[0] for desc in row[1]] if hasattr(row, '__iter__') and not isinstance(row, str) else []
    return dict(zip(cols, row)) if cols else row


def query(db_path, qnum, search_term=None):
    conn = sqlite3.connect(db_path)
    conn.execute("PRAGMA foreign_keys=ON")
    results = None

    # ── Query 1: Total function count per body status ──
    if qnum == 1:
        results = conn.execute("""
            SELECT body_status, COUNT(*) as cnt
            FROM functions
            GROUP BY body_status
        """).fetchall()

    # ── Query 2: State-scoped functions count ──
    elif qnum == 2:
        results = conn.execute("""
            SELECT COUNT(*) as cnt
            FROM functions
            WHERE is_state_scoped = 1
        """).fetchone()

    # ── Query 3: State-scoped functions per package ──
    elif qnum == 3:
        results = conn.execute("""
            SELECT p.internal_package_name, COUNT(*) as func_count
            FROM functions f
            JOIN classes c ON f.class_id = c.class_id
            JOIN packages p ON c.package_id = p.package_id
            WHERE f.is_state_scoped = 1
            GROUP BY p.package_id, p.internal_package_name
            ORDER BY func_count DESC
            LIMIT 20
        """).fetchall()

    # ── Query 4: Functions with bodies vs without ──
    elif qnum == 4:
        results = conn.execute("""
            SELECT body_status, COUNT(*) as cnt
            FROM functions
            GROUP BY body_status
        """).fetchall()

    # ── Query 5: State hierarchy: classes with state-scoped functions ──
    elif qnum == 5:
        results = conn.execute("""
            SELECT c.class_name, c.full_path,
                   COUNT(CASE WHEN f.is_state_scoped = 1 THEN 1 END) as state_funcs,
                   s.state_name
            FROM classes c
            LEFT JOIN functions f ON f.class_id = c.class_id
            LEFT JOIN states s ON f.state_id = s.state_id AND f.is_state_scoped = 1
            GROUP BY c.class_id, c.class_name, c.full_path, s.state_name
            HAVING state_funcs > 0
            ORDER BY state_funcs DESC
            LIMIT 20
        """).fetchall()

    # ── Query 6: Top parent classes ──
    elif qnum == 6:
        results = conn.execute("""
            SELECT parent_name, COUNT(*) as child_count
            FROM class_inheritance
            WHERE parent_name IS NOT NULL
            GROUP BY parent_name
            ORDER BY child_count DESC
        """).fetchall()

    # ── Query 7: Packages and their class counts ──
    elif qnum == 7:
        results = conn.execute("""
            SELECT p.internal_package_name, COUNT(c.class_id) as class_count
            FROM packages p
            LEFT JOIN classes c ON p.package_id = c.package_id
            GROUP BY p.package_id, p.internal_package_name
            ORDER BY class_count DESC
        """).fetchall()

    # ── Query 8: Functions in a specific class ──
    elif qnum == 8:
        # search_term is the class full_path
        results = conn.execute("""
            SELECT function_name, full_path, body_status, is_state_scoped
            FROM functions
            WHERE class_id = (
                SELECT class_id FROM classes WHERE full_path = ?
            )
        """, (search_term,)).fetchall()

    # ── Query 9: Property declarations for a class ──
    elif qnum == 9:
        results = conn.execute("""
            SELECT property_name, property_type, property_flags, raw_declaration
            FROM properties
            WHERE class_id = (
                SELECT class_id FROM classes WHERE full_path = ?
            )
        """, (search_term,)).fetchall()

    # ── Query 10: Package import dependencies ──
    elif qnum == 10:
        results = conn.execute("""
            SELECT imported_package_name, resolution_status,
                   resolved_package_id
            FROM package_imports
            WHERE importing_package_id = (
                SELECT package_id FROM packages WHERE internal_package_name = ?
            )
        """, (search_term,)).fetchall()

    # ── Query 11: Unresolved operator overloads ──
    elif qnum == 11:
        results = conn.execute("""
            SELECT full_path, body_status, native_status, function_name
            FROM functions
            WHERE body_status = 'unresolved'
            ORDER BY full_path
        """).fetchall()

    # ── Query 12: Cross-version symbol mapping candidates ──
    elif qnum == 12:
        # Look at symbol_mappings with candidate status
        results = conn.execute("""
            SELECT sm.mapping_id, sm.mapping_method, sm.confidence,
                   sf.function_name || '.' || c1.class_name || '.' || p1.internal_package_name as source,
                   tf.function_name || '.' || c2.class_name || '.' || p2.internal_package_name as target
            FROM symbol_mappings sm
            JOIN functions sf ON sm.source_function_id = sf.function_id
            JOIN classes c1 ON sf.class_id = c1.class_id
            JOIN packages p1 ON c1.package_id = p1.package_id
            JOIN functions tf ON sm.target_function_id = tf.function_id
            JOIN classes c2 ON tf.class_id = c2.class_id
            JOIN packages p2 ON c2.package_id = p2.package_id
            WHERE sm.mapping_status = 'candidate'
            ORDER BY sm.confidence DESC
            LIMIT 20
        """).fetchall()

    # ── Query 13: Functions without bodies (placeholder + unresolved) ──
    elif qnum == 13:
        results = conn.execute("""
            SELECT full_path, body_status, native_status, function_name
            FROM functions
            WHERE body_status IN ('placeholder', 'unresolved')
            ORDER BY body_status, full_path
        """).fetchall()

    # ── Query 14: Top-called functions (call targets) ──
    elif qnum == 14:
        results = conn.execute("""
            SELECT tf.function_name, c2.class_name, p2.internal_package_name,
                   COUNT(*) as call_count
            FROM function_calls fc
            JOIN functions sf ON fc.source_function_id = sf.function_id
            JOIN functions tf ON fc.target_function_id = tf.function_id
            JOIN classes c1 ON sf.class_id = c1.class_id
            JOIN packages p1 ON c1.package_id = p1.package_id
            JOIN classes c2 ON tf.class_id = c2.class_id
            JOIN packages p2 ON c2.package_id = p2.package_id
            GROUP BY tf.function_id
            ORDER BY call_count DESC
            LIMIT 20
        """).fetchall()

    # ── Query 15: Source-set distribution of functions ──
    elif qnum == 15:
        results = conn.execute("""
            SELECT ss.source_name,
                   COUNT(CASE WHEN f.body_status = 'has_body' THEN 1 END) as with_body,
                   COUNT(CASE WHEN f.body_status = 'unresolved' THEN 1 END) as unresolved,
                   COUNT(CASE WHEN f.body_status = 'placeholder' THEN 1 END) as placeholder
            FROM functions f
            JOIN classes c ON f.class_id = c.class_id
            JOIN packages p ON c.package_id = p.package_id
            JOIN source_sets ss ON p.source_set_id = ss.source_set_id
            GROUP BY ss.source_name
        """).fetchall()

    # ── Additional lookups ──
    elif qnum == 16:  # Functions by type
        results = conn.execute("""
            SELECT function_type, COUNT(*) as cnt
            FROM functions
            WHERE function_type IS NOT NULL
            GROUP BY function_type
        """).fetchall()

    elif qnum == 17:  # Functions with native status
        results = conn.execute("""
            SELECT native_status, COUNT(*) as cnt
            FROM functions
            GROUP BY native_status
        """).fetchall()

    elif qnum == 18:  # Search by function name pattern
        results = conn.execute("""
            SELECT full_path, function_name, body_status, is_state_scoped
            FROM functions
            WHERE function_name LIKE ?
            LIMIT 20
        """, (f"%{search_term}%",)).fetchall()

    elif qnum == 19:  # State distribution across classes
        results = conn.execute("""
            SELECT c.class_name, s.state_name, COUNT(*) as func_count
            FROM functions f
            JOIN classes c ON f.class_id = c.class_id
            JOIN states s ON f.state_id = s.state_id
            WHERE f.is_state_scoped = 1
            GROUP BY c.class_id, s.state_name
            HAVING func_count > 0
            ORDER BY func_count DESC
            LIMIT 30
        """).fetchall()

    elif qnum == 20:  # Evidence count per source type
        results = conn.execute("""
            SELECT source_type, COUNT(*) as cnt
            FROM evidence
            GROUP BY source_type
        """).fetchall()

    else:
        print(f"Unknown query number: {qnum}")

    if results:
        print(f"\n=== Query {qnum} ===")
        for r in results:
            print(f"  {r}")

    conn.close()
    return results


def main():
    ap = __import__("argparse").ArgumentParser(description="Phase 2D Query Tool")
    ap.add_argument("--db", default=os.path.join(ROOT, "database/postal2_reverse.sqlite3"))
    ap.add_argument("--query", type=int, default=0, help="Query number (1-20, or 0 for list)")
    ap.add_argument("--search", type=str, default=None, help="Search term for queries 8, 18")
    args = ap.parse_args()

    db_path = args.db

    # If query 0, list available queries
    if args.query == 0:
        print("Available queries (1-20+):")
        print("  1: Function count by body status")
        print("  2: State-scoped function total")
        print("  3: State-scoped functions per package")
        print("  4: Functions with bodies breakdown")
        print("  5: State hierarchy sample")
        print("  6: Top parent classes")
        print("  7: Packages and class counts")
        print("  8: Functions in a specific class (provide --search class full_path)")
        print("  9: Property declarations for a class (provide --search class full_path)")
        print("  10: Package import dependencies (provide --search internal_package_name)")
        print("  11: Unresolved operator overloads")
        print("  12: Cross-version symbol mapping candidates")
        print("  13: Functions without complete bodies")
        print("  14: Top-called functions (call targets)")
        print("  15: Source-set distribution of functions")
        print("  16: Functions by type")
        print("  17: Functions by native status")
        print("  18: Search functions by name pattern (provide --search term)")
        print("  19: State distribution across classes")
        print("  20: Evidence count per source type")
        return 0

    query(db_path, args.query, args.search)


if __name__ == "__main__":
    main()
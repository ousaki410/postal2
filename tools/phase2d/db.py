#!/usr/bin/env python3
"""Phase 2D core database module.

Responsibilities:
- Open SQLite connection.
- Enable foreign_keys.
- Configure reasonable journal and synchronous settings.
- Provide transaction context.
- Verify schema migration.
- Provide database integrity helper.
- Provide reusable insert helpers.
"""
import sqlite3
import json
import os
import sys
from contextlib import contextmanager
from datetime import datetime


class Database:
    """Wrapper around a Phase 2D SQLite database."""

    SCHEMA_VERSION = "2D-1.0"

    def __init__(self, path: str = "database/postal2_reverse.sqlite3", init_schema: bool = False):
        self.path = path
        self.conn = sqlite3.connect(path)
        self.conn.execute("PRAGMA foreign_keys=ON")
        self.conn.execute("PRAGMA journal_mode=WAL")
        self.conn.execute("PRAGMA synchronous=NORMAL")
        if init_schema:
            self._apply_schema()
        self._migration_version = self.SCHEMA_VERSION
        self._verified = False
        self._ensure_migration()

    # -----------------------------------------------------------------
    # Migration / schema verification
    # -----------------------------------------------------------------
    def _apply_schema(self):
        """Apply schema.sql if schema_migrations table does not exist."""
        # Check if schema already exists
        cur = self.conn.execute(
            "SELECT name FROM sqlite_master WHERE type='table' AND name='schema_migrations'"
        )
        if cur.fetchone():
            return  # schema already present
        # Locate schema.sql relative to this module
        schema_path = os.path.join(
            os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))),
            "database", "schema.sql"
        )
        if not os.path.exists(schema_path):
            raise FileNotFoundError(f"schema.sql not found at {schema_path}")
        with open(schema_path, "r", encoding="utf-8") as f:
            schema_sql = f.read()
        self.conn.executescript(schema_sql)
        self.conn.commit()

    def _ensure_migration(self):
        """Verify (and record) the schema migration version."""
        cur = self.conn.execute(
            "SELECT version FROM schema_migrations WHERE id = 1"
        )
        row = cur.fetchone()
        if not row:
            self.conn.execute(
                "INSERT OR IGNORE INTO schema_migrations (id, version, description)"
                f" VALUES (1, '{self._migration_version}',"
                " 'Phase 2D initial unified reverse-engineering schema')"
            )
            self.conn.commit()
        elif row[0] != self._migration_version:
            print(f"[WARN] Migration version mismatch: expected {self._migration_version}, got {row[0]}")
        else:
            self._verified = True

    def verify_migration(self) -> bool:
        """Return True if schema migration is present and up-to-date."""
        return self._verified

    # -----------------------------------------------------------------
    # Transaction context manager
    # -----------------------------------------------------------------
    @contextmanager
    def transaction(self):
        """Yield a transactional context. Commits on success, rolls back on exception."""
        try:
            self.conn.execute("BEGIN")
            yield self.conn
            self.conn.execute("COMMIT")
            self.conn.execute("PRAGMA optimize")
        except Exception:
            self.conn.execute("ROLLBACK")
            raise

    # -----------------------------------------------------------------
    # Integrity helpers
    # -----------------------------------------------------------------
    def integrity_check(self) -> str:
        """Run PRAGMA integrity_check and foreign-key check; return result text."""
        ic = self.conn.execute("PRAGMA integrity_check").fetchone()[0]
        if ic != "ok":
            return f"integrity_check FAILED: {ic}"
        fk = self.conn.execute("PRAGMA foreign_key_check").fetchall()
        if fk:
            return f"integrity_check ok, but {len(fk)} foreign-key violations"
        return "integrity_check ok"

    # -----------------------------------------------------------------
    # Reusable upsert helpers
    # -----------------------------------------------------------------
    def upsert(self, table: str, cols: dict, unique_cols: list, update_cols: list | None = None,
               commit: bool = True):
        """Insert or replace a row.

        Args:
            table: table name
            cols: dict of column_name -> value
            unique_cols: list of column names that form the uniqueness constraint
            update_cols: optional list of columns to UPDATE if a duplicate is found
            commit: commit immediately (set False inside a transaction)
        """
        cols = dict(cols)
        placeholders = ", ".join(f":{k}" for k in cols)
        set_clause = ", ".join(f"{k}=excluded.{k}" for k in update_cols) if update_cols else ""
        sql = f"INSERT INTO {table} ({', '.join(cols.keys())}) VALUES ({placeholders})"
        if update_cols:
            sql += f" ON CONFLICT({', '.join(unique_cols)}) DO UPDATE SET {set_clause}"
        elif unique_cols:
            sql += f" ON CONFLICT({', '.join(unique_cols)}) DO NOTHING"
        self.conn.execute(sql, cols)
        if commit:
            self.conn.commit()

    # -----------------------------------------------------------------
    # Source-set management
    # -----------------------------------------------------------------
    def set_source_sets(self, source_sets: list[dict]):
        """Populate the source_sets table.

        Each dict: {source_name, version, source_type, source_root, description}
        """
        for ss in source_sets:
            self.upsert(
                "source_sets",
                {"source_name": ss["source_name"], "version": ss["version"],
                 "source_type": ss["source_type"], "source_root": ss["source_root"],
                 "description": ss.get("description")},
                unique_cols=["source_name"],
                commit=False,
            )
        self.conn.commit()

    # -----------------------------------------------------------------
    # Package identity: the 50-game packages + reference sets
    # -----------------------------------------------------------------
    def upsert_package(self, pkg: dict, source_set_name: str = "v5100_Linux", commit: bool = True):
        """Insert a package record.

        Required keys (with expected names from our manifests):
        - package_id: stable internal ID
        - source_set_id: FK to source_sets (will be resolved if name given)
        - internal_package_name: e.g. 'Core'
        - source_filename: relative path like 'game/POSTAL 2/Core.u'
        - source_path: absolute path
        - game_region: optional
        - file_size: bytes
        - sha256: hex string
        - package_status: default 'recovered'
        """
        # resolve source_set_id from name if needed
        sid = self.conn.execute(
            "SELECT source_set_id FROM source_sets WHERE source_name = ?", (source_set_name,)
        ).fetchone()
        if not sid:
            raise ValueError(f"Unknown source_set_name: {source_set_name}")
        sid = sid[0]

        # ensure unique (source_set_id, internal_package_name)
        self.upsert(
            "packages",
            {
                "package_id": pkg.get("package_id"),
                "source_set_id": sid,
                "internal_package_name": pkg.get("internal_package_name", ""),
                "source_filename": pkg.get("source_filename", ""),
                "source_path": pkg.get("source_path", ""),
                "game_region": pkg.get("game_region"),
                "file_size": pkg.get("file_size"),
                "sha256": pkg.get("sha256"),
                "package_status": pkg.get("package_status", "recovered"),
            },
            unique_cols=["source_set_id", "internal_package_name"],
            commit=commit,
        )

    # -----------------------------------------------------------------
    # Class import helpers
    # -----------------------------------------------------------------
    def upsert_class(self, cls: dict, package_id: str, commit: bool = True):
        """Insert a class record.

        Required keys:
        - class: the class name (last segment)
        - full_path: e.g. 'Postal2Game.P2Screen.RenderScreen' (no trailing ')
        - object_index: int or None
        - parent_class_name: resolved parent or None
        - class_flags: optional string
        - source_file: the .u file name
        - extraction_status: 'ok' | 'skipped' | 'failed'
        """
        # Ensure package_id maps to our packages table
        self.upsert(
            "classes",
            {
                "package_id": package_id,
                "class_name": cls.get("class", ""),
                "full_path": cls.get("full_path", ""),
                "object_index": cls.get("object_index"),
                "parent_class_name": cls.get("parent_class_name"),
                "class_flags": cls.get("class_flags"),
                "source_file": cls.get("source_file"),
                "extraction_status": cls.get("extraction_status", "ok"),
            },
            unique_cols=["package_id", "full_path"],
            commit=commit,
        )

    # -----------------------------------------------------------------
    # Function import (Phase 2B + 2C merge)
    # -----------------------------------------------------------------
    def upsert_function(self, fn: dict, class_id: int, commit: bool = True):
        """Insert a function record.

        Required keys (from our combined function_manifest):
        - function_name: without trailing apostrophe
        - full_path: full path from manifest, e.g. 'Postal2Game.P2Screen.RenderScreen'
        - state_id: FK to states (or NULL)
        - is_state_scoped: 0 or 1
        - function_type: 'function' | 'event' | 'native' | etc.
        - native_status: 'native' | 'non_native' | 'unknown'
        - body_status: 'has_body' | 'placeholder' | 'unresolved' | etc.
        - source_output_path: path under decompiled_functions/
        - source_output_sha256: sha256 of that .uc file (or None)
        - extraction_status: 'ok' | 'crash' | 'timeout' | etc.
        - extraction_run_id: which build run produced this
        """
        self.upsert(
            "functions",
            {
                "class_id": class_id,
                "function_name": fn.get("function", ""),
                "full_path": fn.get("full_path", ""),
                "state_id": fn.get("state_id"),  # FK resolved externally; we store raw for now
                "is_state_scoped": 1 if fn.get("is_state_scoped") else 0,
                "function_type": fn.get("function_type", "unknown"),
                "native_status": fn.get("native_status", "unknown"),
                "body_status": fn.get("body_status", "unresolved"),
                "source_output_path": fn.get("source_output_path"),
                "source_output_sha256": fn.get("source_output_sha256"),
                "extraction_status": fn.get("extraction_status", "ok"),
                "extraction_run_id": fn.get("extraction_run_id"),
            },
            unique_cols=["class_id", "full_path"],
            update_cols=["function_name", "state_id", "is_state_scoped", "function_type",
                         "native_status", "body_status", "source_output_path",
                         "source_output_sha256", "extraction_status", "extraction_run_id"],
            commit=commit,
        )

    # -----------------------------------------------------------------
    # State import
    # -----------------------------------------------------------------
    def upsert_state(self, state: dict, class_id: int, commit: bool = True):
        """Insert a state record for a class."""
        self.upsert(
            "states",
            {
                "class_id": class_id,
                "state_name": state.get("state_name", ""),
                "state_flags": state.get("state_flags"),
                "parent_state": state.get("parent_state"),
            },
            unique_cols=["class_id", "state_name"],
            commit=commit,
        )

    # -----------------------------------------------------------------
    # Evidence import
    # -----------------------------------------------------------------
    def upsert_evidence(self, ev: dict):
        """Insert an evidence record.

        Required keys:
        - evidence_id: stable hash or ID
        - source_type: e.g. 'phase2b_extraction_log'
        - source_path: path to source
        - source_hash: sha256 of source record
        - line_start / line_end / bytecode_offset: optional
        - evidence_description: human summary
        - confidence: 0.0 .. 1.0
        - verification_status: 'verified' | 'unverified'
        """
        eid = ev.get("evidence_id", "")
        self.conn.execute(
            "INSERT OR REPLACE INTO evidence "
            "(evidence_id, source_type, source_path, source_hash, line_start, line_end, "
            "bytecode_offset, evidence_description, confidence, verification_status) "
            "VALUES (:eid, :st, :sp, :sh, :ls, :le, :bo, :ed, :cf, :vs)",
            {
                "eid": eid,
                "st": ev.get("source_type", ""),
                "sp": ev.get("source_path", ""),
                "sh": ev.get("source_hash", ""),
                "ls": ev.get("line_start"),
                "le": ev.get("line_end"),
                "bo": ev.get("bytecode_offset"),
                "ed": ev.get("evidence_description", ""),
                "cf": ev.get("confidence", 1.0),
                "vs": ev.get("verification_status", "unverified"),
            },
        )
        self.conn.commit()

    # -----------------------------------------------------------------
    # Function-call import
    # -----------------------------------------------------------------
    def upsert_function_call(self, call: dict):
        """Insert a function-call relationship."""
        self.upsert(
            "function_calls",
            {
                "source_function_id": call.get("source_function_id"),
                "target_function_id": call.get("target_function_id"),
                "target_symbol": call.get("target_symbol"),
                "call_kind": call.get("call_kind", "unknown"),
                "resolution_status": call.get("resolution_status", "unresolved"),
                "evidence_id": call.get("evidence_id"),
            },
            unique_cols=["source_function_id", "target_symbol"],  # allow duplicate targets
        )

    # -----------------------------------------------------------------
    # Symbol mapping import (cross-version)
    # -----------------------------------------------------------------
    def upsert_symbol_mapping(self, mapping: dict):
        """Insert a cross-version candidate mapping."""
        self.upsert(
            "symbol_mappings",
            {
                "source_function_id": mapping.get("source_function_id"),
                "target_function_id": mapping.get("target_function_id"),
                "mapping_method": mapping.get("mapping_method", "unknown"),
                "confidence": mapping.get("confidence", 0.5),
                "mapping_status": mapping.get("mapping_status", "candidate"),
                "evidence_id": mapping.get("evidence_id"),
            },
            unique_cols=[],  # keep candidates even if duplicate
        )

    # -----------------------------------------------------------------
    # Property import
    # -----------------------------------------------------------------
    def upsert_property(self, prop: dict, class_id: int):
        """Insert a property record."""
        self.upsert(
            "properties",
            {
                "class_id": class_id,
                "property_name": prop.get("property_name", ""),
                "property_type": prop.get("property_type"),
                "property_flags": prop.get("property_flags"),
                "object_index": prop.get("object_index"),
                "raw_declaration": prop.get("raw_declaration"),
                "extraction_status": prop.get("extraction_status", "ok"),
            },
            unique_cols=["class_id", "property_name"],  # one property name per class (may differ)
        )

    # -----------------------------------------------------------------
    # Artifact import
    # -----------------------------------------------------------------
    def upsert_artifact(self, art: dict):
        """Insert an artifact record."""
        self.upsert(
            "artifacts",
            {
                "source_set_id": art.get("source_set_id"),
                "artifact_type": art.get("artifact_type", ""),
                "original_path": art.get("original_path"),
                "file_size": art.get("file_size"),
                "sha256": art.get("sha256"),
                "related_package_id": art.get("related_package_id"),
                "related_class_id": art.get("related_class_id"),
                "related_function_id": art.get("related_function_id"),
            },
            unique_cols=[],  # keep all artifacts
        )

    # -----------------------------------------------------------------
    # Convenience: close
    # -----------------------------------------------------------------
    def close(self):
        self.conn.close()


# -----------------------------------------------------------------
# Quick test module (run: python3 -m tools.phase2d.db)
# -----------------------------------------------------------------
if __name__ == "__main__":
    import tempfile
    # Use a temporary DB for testing so we don't disturb the main one
    with tempfile.NamedTemporaryFile(suffix=".sqlite3", delete=False) as tmp:
        tmp_path = tmp.name
    try:
        db = Database(tmp_path, init_schema=True)
        print(f"DB opened: {db.path}")
        print(f"Migration verified: {db.verify_migration()}")
        print(f"Integrity: {db.integrity_check()}")

        # Test upsert a source set
        db.set_source_sets([
            {"source_name": "v5100_Linux", "version": "v5100", "source_type": "linux_rar",
             "source_root": "game/POSTAL 2", "description": "POSTAL 2 v5100 Linux build"},
            {"source_name": "v1407-stp", "version": "1407", "source_type": "unreal_tournament",
             "source_root": "ref/v1407-stp", "description": "StickyToast++ reference"},
            {"source_name": "v1407-kizoky", "version": "1407", "source_type": "unreal_tournament",
             "source_root": "ref/v1407-kizoky", "description": "Kizoky reference"},
        ])
        print("Source sets imported.")

        # Test upsert a package (Phase 2C format)
        db.upsert_package({
            "package_id": "postal2__Core__7b466767cc9a",
            "internal_package_name": "Core",
            "source_filename": "game/POSTAL 2/System/Core.u",
            "source_path": "/agent_data/Projects/postal_rebuilt/game/POSTAL 2/System/Core.u",
            "game_region": "POSTAL 2",
            "file_size": 328643,
            "sha256": "7b466767cc9a...",
            "package_status": "recovered",
        })
        print("Package upserted.")

        # Test upsert a class
        db.upsert_class({
            "class": "Object",
            "full_path": "Core.Object",
            "object_index": None,
            "parent_class_name": None,
            "class_flags": None,
            "source_file": "Core.u",
            "extraction_status": "ok",
        }, package_id="postal2__Core__7b466767cc9a")
        class_id = db.conn.execute("SELECT class_id FROM classes WHERE full_path='Core.Object'").fetchone()[0]
        print("Class upserted.")

        # Test upsert a function
        db.upsert_function({
            "function": "RenderScreen",
            "full_path": "Postal2Game.P2Screen.RenderScreen",
            "is_state_scoped": False,
            "function_type": "function",
            "native_status": "unknown",
            "body_status": "has_body",
            "source_output_path": "decompiled_functions/Postal2Game/P2Screen/RenderScreen.uc",
            "source_output_sha256": None,
            "extraction_status": "ok",
            "extraction_run_id": 1,
        }, class_id=class_id)
        print("Function upserted.")
        db.conn.commit()
        print(f"Integrity after inserts: {db.integrity_check()}")

        db.close()
        print("\nAll core DB tests passed!")

    finally:
        os.unlink(tmp_path)
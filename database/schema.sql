-- Phase 2D: SQLite normalized schema for POSTAL 2 reverse engineering dataset
-- ==========================================================================
-- Source sets: v5100_Linux, v1407-stp, v1407-kizoky
-- ==========================================================================

PRAGMA foreign_keys=ON;

-- -----------------------------------------------------
-- MIGRATIONS TABLE -- version the schema
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS schema_migrations (
    id INTEGER PRIMARY KEY CHECK (id = 1),
    version TEXT NOT NULL,
    applied_at TIMESTAMP DEFAULT (datetime('now')),
    description TEXT
);

-- -----------------------------------------------------
-- SOURCE SETS -- three engine builds
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS source_sets (
    source_set_id   INTEGER PRIMARY KEY,
    source_name     TEXT    NOT NULL UNIQUE,
    version         TEXT    NOT NULL,
    source_type     TEXT    NOT NULL,
    source_root     TEXT    NOT NULL,
    description     TEXT,
    imported_at     TIMESTAMP DEFAULT (datetime('now'))
);

-- -----------------------------------------------------
-- PACKAGES -- one row per .u package
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS packages (
    package_id            TEXT    PRIMARY KEY,
    source_set_id         INTEGER NOT NULL REFERENCES source_sets(source_set_id),
    internal_package_name TEXT    NOT NULL,
    source_filename       TEXT    NOT NULL,
    source_path           TEXT    NOT NULL,
    game_region           TEXT,
    file_size             INTEGER,
    sha256                TEXT,
    package_status        TEXT    DEFAULT 'recovered',
    imported_at           TIMESTAMP DEFAULT (datetime('now')),
    UNIQUE (source_set_id, internal_package_name)
);

-- -----------------------------------------------------
-- PACKAGE IMPORTS -- which package depends on which
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS package_imports (
    importing_package_id   TEXT    NOT NULL REFERENCES packages(package_id),
    imported_package_name  TEXT    NOT NULL,
    resolved_package_id    TEXT    REFERENCES packages(package_id),
    resolution_status      TEXT    DEFAULT 'unknown',
    evidence_id            TEXT,
    imported_at            TIMESTAMP DEFAULT (datetime('now')),
    PRIMARY KEY (importing_package_id, imported_package_name)
);

-- -----------------------------------------------------
-- CLASSES -- class definitions per package
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS classes (
    class_id            INTEGER PRIMARY KEY AUTOINCREMENT,
    package_id          TEXT    NOT NULL REFERENCES packages(package_id),
    class_name          TEXT    NOT NULL,
    full_path           TEXT    NOT NULL,
    object_index        INTEGER,
    parent_class_name   TEXT,
    class_flags         TEXT,
    source_file         TEXT,
    extraction_status   TEXT    DEFAULT 'ok',
    UNIQUE (package_id, full_path)
);

-- -----------------------------------------------------
-- CLASS INHERITANCE -- parent/child links
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS class_inheritance (
    inheritance_id      INTEGER PRIMARY KEY AUTOINCREMENT,
    child_class_id      INTEGER NOT NULL REFERENCES classes(class_id),
    parent_class_id     INTEGER REFERENCES classes(class_id),
    parent_name         TEXT,
    resolution_status   TEXT    DEFAULT 'unresolved',
    evidence_id         TEXT,
    UNIQUE (child_class_id, parent_name)
);

-- -----------------------------------------------------
-- STATES -- state groups attached to classes
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS states (
    state_id            INTEGER PRIMARY KEY AUTOINCREMENT,
    class_id            INTEGER NOT NULL REFERENCES classes(class_id),
    state_name          TEXT    NOT NULL,
    state_flags         TEXT,
    parent_state        TEXT,
    source_evidence_id  TEXT,
    UNIQUE (class_id, state_name)
);

-- -----------------------------------------------------
-- FUNCTIONS -- the core function table
-- Identity is (class_id, full_path), NOT function_name alone.
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS functions (
    function_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    class_id             INTEGER NOT NULL REFERENCES classes(class_id),
    function_name        TEXT    NOT NULL,
    full_path            TEXT    NOT NULL,
    state_id             INTEGER REFERENCES states(state_id),
    is_state_scoped      INTEGER NOT NULL DEFAULT 0,
    function_type        TEXT    DEFAULT 'unknown',
    native_status        TEXT    DEFAULT 'unknown',
    body_status          TEXT    DEFAULT 'unresolved',
    source_output_path   TEXT,
    source_output_sha256 TEXT,
    extraction_status    TEXT    DEFAULT 'ok',
    extraction_run_id    INTEGER,
    UNIQUE (class_id, full_path)
);

-- -----------------------------------------------------
-- PROPERTIES -- class-level property declarations
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS properties (
    property_id         INTEGER PRIMARY KEY AUTOINCREMENT,
    class_id            INTEGER NOT NULL REFERENCES classes(class_id),
    property_name       TEXT    NOT NULL,
    property_type       TEXT,
    property_flags      TEXT,
    object_index        INTEGER,
    raw_declaration     TEXT,
    extraction_status   TEXT    DEFAULT 'ok'
);

-- -----------------------------------------------------
-- PROPERTY DEFAULTS -- extracted default values
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS property_defaults (
    default_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    property_id         INTEGER NOT NULL REFERENCES properties(property_id),
    raw_default_value   TEXT,
    normalized_value    TEXT,
    value_type          TEXT,
    source_evidence_id  TEXT
);

-- -----------------------------------------------------
-- EXTRACTION RUNS -- one row per pipeline invocation
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS extraction_runs (
    extraction_run_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    source_set_id        INTEGER NOT NULL REFERENCES source_sets(source_set_id),
    tool_version         TEXT    NOT NULL,
    started_at           TIMESTAMP DEFAULT (datetime('now')),
    completed_at         TIMESTAMP,
    total_functions      INTEGER DEFAULT 0,
    attempted_functions  INTEGER DEFAULT 0,
    successful_functions INTEGER DEFAULT 0,
    failed_functions     INTEGER DEFAULT 0,
    crash_count          INTEGER DEFAULT 0,
    timeout_count        INTEGER DEFAULT 0,
    notes                TEXT
);

-- -----------------------------------------------------
-- ARTIFACTS -- stored .uc output files and reference .uc files
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS artifacts (
    artifact_id         INTEGER PRIMARY KEY AUTOINCREMENT,
    source_set_id       INTEGER NOT NULL REFERENCES source_sets(source_set_id),
    artifact_type       TEXT    NOT NULL,
    original_path       TEXT,
    file_size           INTEGER,
    sha256              TEXT,
    related_package_id  TEXT REFERENCES packages(package_id),
    related_class_id    INTEGER REFERENCES classes(class_id),
    related_function_id INTEGER REFERENCES functions(function_id)
);

-- -----------------------------------------------------
-- EVIDENCE -- traceability for every inferred relationship
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS evidence (
    evidence_id          TEXT    PRIMARY KEY,
    source_type          TEXT    NOT NULL,
    source_path          TEXT,
    source_hash          TEXT,
    line_start           INTEGER,
    line_end             INTEGER,
    bytecode_offset      INTEGER,
    evidence_description TEXT,
    confidence           REAL    DEFAULT 1.0,
    verification_status  TEXT    DEFAULT 'unverified'
);

-- -----------------------------------------------------
-- FUNCTION CALLS -- parsed from function bodies
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS function_calls (
    call_id             INTEGER PRIMARY KEY AUTOINCREMENT,
    source_function_id  INTEGER NOT NULL REFERENCES functions(function_id),
    target_function_id  INTEGER REFERENCES functions(function_id),
    target_symbol       TEXT,
    call_kind           TEXT    DEFAULT 'unknown',
    resolution_status   TEXT    DEFAULT 'unresolved',
    evidence_id         TEXT REFERENCES evidence(evidence_id)
);

-- -----------------------------------------------------
-- SYMBOL MAPPINGS -- cross-version candidate mappings
-- NEVER mark VERIFIED without evidence.
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS symbol_mappings (
    mapping_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    source_function_id  INTEGER NOT NULL REFERENCES functions(function_id),
    target_function_id  INTEGER NOT NULL REFERENCES functions(function_id),
    mapping_method      TEXT    NOT NULL,
    confidence          REAL    DEFAULT 0.5,
    mapping_status      TEXT    DEFAULT 'candidate',
    evidence_id         TEXT REFERENCES evidence(evidence_id)
);

-- -----------------------------------------------------
-- PARSE WARNINGS -- unresolved parser issues
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS parse_warnings (
    warning_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    source_path         TEXT    NOT NULL,
    entity_type         TEXT    NOT NULL,
    entity_identifier   TEXT    NOT NULL,
    warning_type        TEXT    NOT NULL,
    warning_message     TEXT    NOT NULL,
    resolution_status   TEXT    DEFAULT 'pending',
    added_at            TIMESTAMP DEFAULT (datetime('now'))
);

-- -----------------------------------------------------
-- INDEXES
-- -----------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_functions_class_id        ON functions(class_id);
CREATE INDEX IF NOT EXISTS idx_functions_state_id        ON functions(state_id);
CREATE INDEX IF NOT EXISTS idx_functions_full_path       ON functions(full_path);
CREATE INDEX IF NOT EXISTS idx_functions_name            ON functions(function_name);
CREATE INDEX IF NOT EXISTS idx_functions_is_state_scoped ON functions(is_state_scoped);
CREATE INDEX IF NOT EXISTS idx_classes_package_id        ON classes(package_id);
CREATE INDEX IF NOT EXISTS idx_classes_full_path         ON classes(full_path);
CREATE INDEX IF NOT EXISTS idx_classes_name              ON classes(class_name);
CREATE INDEX IF NOT EXISTS idx_class_inheritance_child   ON class_inheritance(child_class_id);
CREATE INDEX IF NOT EXISTS idx_class_inheritance_parent  ON class_inheritance(parent_class_id);
CREATE INDEX IF NOT EXISTS idx_states_class_id           ON states(class_id);
CREATE INDEX IF NOT EXISTS idx_package_imports_resolved  ON package_imports(resolved_package_id);
CREATE INDEX IF NOT EXISTS idx_evidence_source           ON evidence(source_type, source_path);
CREATE INDEX IF NOT EXISTS idx_symbol_mappings_source    ON symbol_mappings(source_function_id);
CREATE INDEX IF NOT EXISTS idx_symbol_mappings_target    ON symbol_mappings(target_function_id);
CREATE INDEX IF NOT EXISTS idx_properties_class_id       ON properties(class_id);
CREATE INDEX IF NOT EXISTS idx_property_defaults_prop    ON property_defaults(property_id);
CREATE INDEX IF NOT EXISTS idx_function_calls_source     ON function_calls(source_function_id);
CREATE INDEX IF NOT EXISTS idx_function_calls_target     ON function_calls(target_function_id);
CREATE INDEX IF NOT EXISTS idx_artifacts_package         ON artifacts(related_package_id);
CREATE INDEX IF NOT EXISTS idx_artifacts_function        ON artifacts(related_function_id);
CREATE INDEX IF NOT EXISTS idx_parse_warnings_entity     ON parse_warnings(entity_type, entity_identifier);

-- -----------------------------------------------------
-- SCHEMA VERSION RECORD
-- -----------------------------------------------------
INSERT OR IGNORE INTO schema_migrations (id, version, description)
    VALUES (1, '2D-1.0', 'Phase 2D initial unified reverse-engineering schema');

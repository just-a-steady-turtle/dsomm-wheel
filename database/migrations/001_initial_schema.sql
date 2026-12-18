-- Allow blocking foreign keys on object creation
PRAGMA foreign_keys = ON;

-- Begins the transaction, making next line ATOMIC.
BEGIN TRANSACTION;

-- ==================================================
-- DSOMM reference data
-- ==================================================

CREATE TABLE dimension(
    id INTEGER PRIMARY KEY,

    name TEXT NOT NULL UNIQUE
) STRICT;

CREATE TABLE category(
    id INTEGER PRIMARY KEY,

    dimension_id INTEGER NOT NULL,

    name TEXT NOT NULL UNIQUE,

    FOREIGN KEY (dimension_id)
        REFERENCES dimension(id)
        ON DELETE RESTRICT
) STRICT;

CREATE TABLE activity(
    uid TEXT PRIMARY KEY,

    category_id INTEGER NOT NULL,

    name TEXT NOT NULL UNIQUE, 

    level INTEGER NOT NULL
        CHECK(level BETWEEN 1 and 5),

    FOREIGN KEY (category_id)
        REFERENCES category(id)
        ON DELETE RESTRICT
) STRICT;

-- ==================================================
-- Client data
-- ==================================================
CREATE TABLE tenant (
    uid TEXT PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
) STRICT;

CREATE TABLE admin (
    username TEXT NOT NULL,
    tenant_uid TEXT NOT NULL,
    password_hash TEXT NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY(username, tenant_uid)
) STRICT;

-- ==================================================
-- Organizational assessment data
-- ==================================================

-- Stores the current organizational assessment of an activity.
CREATE TABLE activity_assessment(
    client_uid TEXT NOT NULL,
    activity_uid TEXT NOT NULL,
    
    status INTEGER NOT NULL
        CHECK(status IN(0, 1, 2, 3, 4, 5, 6)),

    criticality INTEGER
        CHECK(criticality BETWEEN 1 AND 10),

    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (client_uid, activity_uid)

    FOREIGN KEY (activity_uid)
        REFERENCES activity(uid)
        ON DELETE RESTRICT,

    FOREIGN KEY (client_uid)
        REFERENCES client(uid)
        ON DELETE RESTRICT
) STRICT;

CREATE INDEX idx_activity_category_id
    ON activity(category_id);

COMMIT;
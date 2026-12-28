-- S2-02 · Вариант 2.2 · LT-22
CREATE SCHEMA IF NOT EXISTS s2_lt;

CREATE TABLE IF NOT EXISTS s2_lt.shipments (
    id SERIAL PRIMARY KEY,
    unit_code TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT now(),
    tracking TEXT,
    destination TEXT
);

ALTER TABLE s2_lt.shipments
    ADD COLUMN IF NOT EXISTS tracking TEXT,
    ADD COLUMN IF NOT EXISTS destination TEXT;

CREATE ROLE s2_reader NOLOGIN;
CREATE ROLE s2_editor NOLOGIN;

GRANT USAGE ON SCHEMA s2_lt TO s2_reader, s2_editor;
GRANT SELECT ON s2_lt.shipments TO s2_reader;
GRANT SELECT, INSERT, UPDATE ON s2_lt.shipments TO s2_editor;
GRANT USAGE, SELECT ON SEQUENCE s2_lt.shipments_id_seq TO s2_editor;

INSERT INTO s2_lt.shipments (unit_code, tracking, destination)
VALUES ('LT-22', 'TRK-LT-22', 'Склад №2');
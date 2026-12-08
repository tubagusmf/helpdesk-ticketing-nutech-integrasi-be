
-- +migrate Up
ALTER TABLE locations
ADD COLUMN code_prefix VARCHAR(10) NOT NULL DEFAULT '';

CREATE UNIQUE INDEX IF NOT EXISTS idx_locations_code_prefix_active
ON locations (UPPER(BTRIM(code_prefix)))
WHERE deleted_at IS NULL
AND BTRIM(code_prefix) <> '';

-- +migrate Down
DROP INDEX IF EXISTS idx_locations_code_prefix_active;

ALTER TABLE locations
DROP COLUMN IF EXISTS code_prefix;
-- Question: none — staging schema.
-- MHSDS published data is LONG format: one row per period/breakdown/org/measure.
-- Stage it raw (all text), then type and pivot in views (02_views.sql).

CREATE TABLE IF NOT EXISTS mhsds_staging (
    reporting_period    text,
    breakdown           text,   -- e.g. 'England', 'ICB', 'Provider'
    primary_level       text,   -- org code at that breakdown
    primary_level_desc  text,   -- org name
    measure_id          text,   -- e.g. 'MHS01'
    measure_name        text,
    measure_value       text    -- staged as text: contains '*' suppression markers
);

-- Load pattern:
-- \copy mhsds_staging FROM 'data/raw/mhsds_final_may2026.csv' WITH (FORMAT csv, HEADER true);

-- View layer (build in 02_views.sql):
--   * cast reporting_period to date, measure_value to numeric (NULLIF '*')
--   * one view per breakdown level (national / icb / provider)

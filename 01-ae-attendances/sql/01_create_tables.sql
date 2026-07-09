-- Question: none — schema setup.
-- One row per provider per month, mirroring the NHS England monthly file.
-- Adjust columns to match the actual file after first download (column names
-- shift slightly between years).

CREATE TABLE IF NOT EXISTS ae_monthly (
    period          date        NOT NULL,   -- first day of the month
    org_code        text        NOT NULL,   -- ODS provider code
    org_name        text        NOT NULL,
    attendances_type1   integer,            -- major A&E departments
    attendances_type2   integer,
    attendances_type3   integer,
    breaches_4hr_type1  integer,            -- attendances over 4 hours
    breaches_4hr_type2  integer,
    breaches_4hr_type3  integer,
    emergency_admissions integer,
    PRIMARY KEY (period, org_code)
);

-- Load pattern (run in psql after exporting the month to CSV):
-- \copy ae_monthly FROM 'data/csv/ae_2026_05.csv' WITH (FORMAT csv, HEADER true);

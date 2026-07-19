-- Question: none — schema setup.
-- One row per provider per month, mirroring the NHS England monthly file.
-- Adjust columns to match the actual file after first download (column names
-- shift slightly between years).

CREATE TABLE ae_stats (
    period text,
    org_code text,
    parent_org text,
    org_name text,
    ae_attendances_type_1 integer,
    ae_attendances_type_2 integer,
    ae_attendances_other_dept integer,
    ae_attendances_booked_type_1 integer,
    ae_attendances_booked_type_2 integer,
    ae_attendances_booked_other_dept integer,
    over_4hrs_type_1 integer,
    over_4hrs_type_2 integer,
    over_4hrs_other_dept integer,
    over_4hrs_booked_type_1 integer,
    over_4hrs_booked_type_2 integer,
    over_4hrs_booked_other_dept integer,
    waited_4_12hrs_dta integer,
    waited_12plus_hrs_dta integer,
    emergency_admissions_type_1 integer,
    emergency_admissions_type_2 integer,
    emergency_admissions_other_dept integer,
    other_emergency_admissions integer
);

-- Load pattern (run in psql after exporting the month to CSV):
-- \copy ae_monthly FROM 'data/csv/ae_2026_05.csv' WITH (FORMAT csv, HEADER true);

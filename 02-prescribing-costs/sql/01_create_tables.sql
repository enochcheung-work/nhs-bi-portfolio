-- Question: none — schema setup.
-- One row per practice per drug per month (EPD grain).
-- Column list here is the common core; verify against the actual EPD header
-- row before loading (the portal documents the full field list).

CREATE TABLE IF NOT EXISTS epd_monthly (
    year_month      date    NOT NULL,       -- derive from YEAR_MONTH field
    icb_code        text,
    icb_name        text,
    practice_code   text    NOT NULL,
    practice_name   text,
    bnf_code        text    NOT NULL,
    bnf_name        text,
    items           integer,
    quantity        numeric,
    actual_cost     numeric
);

-- No primary key on purpose: bulk-load first, add constraints/indexes after.
-- Indexes to add WHEN queries get slow (week 3-4 material):
-- CREATE INDEX ON epd_monthly (year_month);
-- CREATE INDEX ON epd_monthly (bnf_code);
-- CREATE INDEX ON epd_monthly (icb_code);

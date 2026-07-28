-- NOTE: written by Claude (AI assistant) as a dashboard-support extract for the Tableau build.
-- Q10 (dashboard extract): rank and quartile-band providers by 4-hour performance
-- (latest month), with the national peer median, for the benchmarking view.
-- Window functions (RANK / NTILE / PERCENTILE_CONT) are pulled forward from Project 2
-- on purpose — this is what raises the difficulty of the dashboard task.
-- Volume floor: providers with < 500 attendances are excluded so tiny denominators
-- don't distort the quartile bands.
-- Attendance/breach columns match q2 exactly (Type 1 + Type 2 + Other; booked appts excluded).
WITH latest AS (SELECT max(period) AS p FROM ae_monthly),
prov AS (
    SELECT
        m.org_name,
        m.parent_org,
        SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)) AS attendances,
        1 - SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric
            / NULLIF(SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)), 0) AS performance
    FROM ae_monthly m, latest
    WHERE m.period = latest.p
    GROUP BY m.org_name, m.parent_org
    HAVING SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)) >= 500
),
med AS (   -- national peer median performance across the eligible providers
    SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY performance) AS national_median FROM prov
)
SELECT
    RANK() OVER (ORDER BY p.performance DESC)       AS league_rank,
    p.org_name,
    p.parent_org,
    p.attendances,
    to_char(p.performance * 100, '990.9')           AS four_hour_performance_pct,
    NTILE(4) OVER (ORDER BY p.performance)          AS quartile_band,   -- 1 = worst 25%, 4 = best 25%
    to_char(m.national_median * 100, '990.9')       AS national_median_pct
FROM prov p CROSS JOIN med m
ORDER BY league_rank;

/* 178 eligible providers (>= 500 attendances). National peer median = 78.6%.
   Top: many minor-injury units / walk-in centres at 100% share rank 1 (RANK ties).
   Worst tail (quartile band 1 = worst 25%):
 league_rank |                  org_name                     |             parent_org             | attendances | four_hour_performance_pct | quartile_band | national_median_pct
-------------+-----------------------------------------------+------------------------------------+-------------+---------------------------+---------------+---------------------
         172 | HAMPSHIRE HOSPITALS NHS FOUNDATION TRUST      | NHS ENGLAND SOUTH EAST             |       15212 |   62.6                    |             1 |   78.6
         173 | DORSET COUNTY HOSPITAL NHS FOUNDATION TRUST   | NHS ENGLAND SOUTH WEST             |        4613 |   61.2                    |             1 |   78.6
         174 | COUNTESS OF CHESTER HOSPITAL NHS FDN TRUST     | NHS ENGLAND NORTH WEST             |        8089 |   61.0                    |             1 |   78.6
         175 | WIRRAL UNIVERSITY TEACHING HOSPITAL NHS FDN    | NHS ENGLAND NORTH WEST             |       11406 |   60.9                    |             1 |   78.6
         176 | SURREY AND SUSSEX HEALTHCARE NHS TRUST         | NHS ENGLAND SOUTH EAST             |       10583 |   54.9                    |             1 |   78.6
         177 | THE SHREWSBURY AND TELFORD HOSPITAL NHS TRUST  | NHS ENGLAND MIDLANDS               |       14083 |   52.8                    |             1 |   78.6
         178 | EAST CHESHIRE NHS TRUST                        | NHS ENGLAND NORTH WEST             |        4365 |   49.3                    |             1 |   78.6
(178 rows) */


-- Notes
-- RANK() gives league position (ties share a rank); NTILE(4) splits the ordered set into
-- four equal bands; PERCENTILE_CONT(0.5) is the interpolated median used as the peer
-- reference line in Tableau. Median computed once in the med CTE and cross-joined so it
-- appears on every row. Benchmark methodology is documented in tableau/DASHBOARD_SPEC.md.

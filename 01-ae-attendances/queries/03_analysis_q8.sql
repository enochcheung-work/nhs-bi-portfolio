with CTE AS (
    SELECT
        a.period, 
        b.period AS "next_period",
       SUM(
            COALESCE(a.over_4hrs_type_1, 0) 
            + COALESCE(a.over_4hrs_type_2, 0) 
            + COALESCE(a.over_4hrs_other_dept, 0)
        )::numeric
        /NULLIF(SUM(
            COALESCE(a.ae_attendances_type_1, 0) 
            + COALESCE(a.ae_attendances_type_2, 0) 
            + COALESCE(a.ae_attendances_other_dept, 0)
        ), 0) AS baseline_breach_rate,
        SUM(
            COALESCE(b.over_4hrs_type_1, 0) 
            + COALESCE(b.over_4hrs_type_2, 0) 
            + COALESCE(b.over_4hrs_other_dept, 0)
        )::numeric
        /NULLIF(SUM(
            COALESCE(b.ae_attendances_type_1, 0) 
            + COALESCE(b.ae_attendances_type_2, 0) 
            + COALESCE(b.ae_attendances_other_dept, 0)
        ), 0) AS next_period_breach_rate
    FROM ae_monthly a
LEFT JOIN ae_monthly b ON a.period = b.period::date - INTERVAL '1 month'
WHERE a.period >= '2025-04-01' AND a.period < '2026-04-01'
GROUP BY a.period, b.period
ORDER BY a.period
)

SELECT period,
        next_period,
        to_char((next_period_breach_rate - baseline_breach_rate)*100, '999.99%') AS "breach_rate_change"
FROM CTE;

/*    period   | next_period | breach_rate_change 
------------+-------------+--------------------
 2025-04-01 | 2025-05-01  |    -.67%
 2025-05-01 | 2025-06-01  |    -.19%
 2025-06-01 | 2025-07-01  |    -.84%
 2025-07-01 | 2025-08-01  |     .55%
 2025-08-01 | 2025-09-01  |     .79%
 2025-09-01 | 2025-10-01  |     .86%
 2025-10-01 | 2025-11-01  |    -.01%
 2025-11-01 | 2025-12-01  |     .44%
 2025-12-01 | 2026-01-01  |    1.40%
 2026-01-01 | 2026-02-01  |   -1.66%
 2026-02-01 | 2026-03-01  |   -3.14%
 2026-03-01 |             | 
(12 rows)
*/
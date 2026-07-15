-- National 4-hour performance trend — moving toward or away from 95%?
SELECT 
    period,
    1-SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric
    /NULLIF(SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)), 0) AS "seen within 4 hours",
    0.95 - (1-SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric
    /NULLIF(SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)), 0)) AS "gap to 95% target"
FROM ae_monthly
GROUP BY period
ORDER BY period;

/*   period   | 95_percent_4-hour breach rate 
------------+-------------------------------
 2025-04-01 |        0.74153488706771592538
 2025-05-01 |        0.74824600376391440169
 2025-06-01 |        0.75013557208775724528
 2025-07-01 |        0.75853677036546694628
 2025-08-01 |        0.75304241536832662688
 2025-09-01 |        0.74513019516929726662
 2025-10-01 |        0.73653668095931298652
 2025-11-01 |        0.73666901988989035865
 2025-12-01 |        0.73231279275546848911
 2026-01-01 |        0.71833066749683320094
 2026-02-01 |        0.73495673262307371602
 2026-03-01 |        0.76633478597586830017

--CTE for reference:
WITH national_monthly AS (
    SELECT
        period,
        1 - SUM(COALESCE(over_4hrs_type_1,0) + COALESCE(over_4hrs_type_2,0) + COALESCE(over_4hrs_other_dept,0))::numeric
            / NULLIF(SUM(COALESCE(ae_attendances_type_1,0) + COALESCE(ae_attendances_type_2,0) + COALESCE(ae_attendances_other_dept,0)), 0)
            AS in_4hr_rate
    FROM ae_monthly
    GROUP BY period
)
SELECT
    period,
    in_4hr_rate AS "% seen within 4 hours",
    0.95 - in_4hr_rate AS "gap to 95% target"
FROM national_monthly
ORDER BY period; 
*/
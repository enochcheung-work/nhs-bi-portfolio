-- NOTE: written by Claude (AI assistant) as a dashboard-support extract for the Tableau build.
-- Q9 (dashboard extract): National A&E 4-hour KPIs for the latest month, RAG-rated,
-- plus per-provider performance + RAG for the benchmarking view.
-- Attendance/breach columns match q2 exactly (Type 1 + Type 2 + Other; booked appts excluded).
-- 4-hour performance = 1 - breaches / attendances.
-- RAG: GREEN >= 95% (constitutional standard), AMBER 78-95% (interim recovery target), RED < 78%.

-- 1) National headline KPI row (single row) ---------------------------------
WITH latest AS (SELECT max(period) AS p FROM ae_monthly),
nat AS (   -- national attendances/breaches for the latest month and the month before (for MoM)
    SELECT
        m.period,
        SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric AS breaches,
        SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0))::numeric AS attendances
    FROM ae_monthly m
    WHERE m.period IN ((SELECT p FROM latest), ((SELECT p FROM latest) - INTERVAL '1 month'))
    GROUP BY m.period
),
nat_perf AS (
    SELECT period, attendances, breaches,
           1 - breaches / NULLIF(attendances, 0) AS performance
    FROM nat
),
prov AS (   -- per-provider performance in the latest month, to count how many meet the standard
    SELECT
        1 - SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric
            / NULLIF(SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)), 0) AS performance
    FROM ae_monthly m, latest
    WHERE m.period = latest.p
    GROUP BY m.org_code
    HAVING SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)) > 0
)
SELECT
    cur.period,
    cur.attendances::bigint AS total_attendances,
    cur.breaches::bigint    AS total_breaches,
    to_char(cur.performance * 100, '990.9')                          AS four_hour_performance_pct,
    to_char((cur.performance - prev.performance) * 100, 'S990.9')    AS mom_delta_ppts,
    CASE WHEN cur.performance >= 0.95 THEN 'GREEN'
         WHEN cur.performance >= 0.78 THEN 'AMBER'
         ELSE 'RED' END                                             AS rag,
    (SELECT count(*) FROM prov WHERE performance >= 0.95)           AS providers_meeting_95,
    (SELECT count(*) FROM prov)                                     AS providers_total
FROM nat_perf cur
LEFT JOIN nat_perf prev ON prev.period = cur.period - INTERVAL '1 month'
WHERE cur.period = (SELECT p FROM latest);

/*    period   | total_attendances | total_breaches | four_hour_performance_pct | mom_delta_ppts | rag | providers_meeting_95 | providers_total
------------+-------------------+----------------+---------------------------+----------------+-----+----------------------+-----------------
 2026-03-01 |           2351347 |         549428 |   76.6                    |   +3.1         | RED |                   64 |             188
(1 row)  -- national 4-hr performance 76.6% (RED, below the 78% interim target), up +3.1 ppts MoM; only 64 of 188 providers meet 95% */


-- 2) Per-provider performance + RAG (latest month) — base for the benchmark view ----
WITH latest AS (SELECT max(period) AS p FROM ae_monthly)
SELECT
    m.org_code,
    m.org_name,
    m.parent_org,
    SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)) AS attendances,
    SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))                 AS breaches,
    to_char((1 - SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric
        / NULLIF(SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)), 0)) * 100, '990.9') AS four_hour_performance_pct,
    CASE WHEN 1 - SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric
              / NULLIF(SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)), 0) >= 0.95 THEN 'GREEN'
         WHEN 1 - SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric
              / NULLIF(SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)), 0) >= 0.78 THEN 'AMBER'
         ELSE 'RED' END AS rag
FROM ae_monthly m, latest
WHERE m.period = latest.p
GROUP BY m.org_code, m.org_name, m.parent_org
HAVING SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)) > 0
ORDER BY 1 - SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric
    / NULLIF(SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)), 0) ASC;

/* worst 8 of 188 rows (matches q2's worst-provider list — same column definitions):
 org_code |                     org_name                     |             parent_org              | attendances | breaches | four_hour_performance_pct |  rag
----------+--------------------------------------------------+-------------------------------------+-------------+----------+---------------------------+-------
 RJN      | EAST CHESHIRE NHS TRUST                           | NHS ENGLAND NORTH WEST              |        4365 |     2215 |   49.3                    | RED
 RXW      | THE SHREWSBURY AND TELFORD HOSPITAL NHS TRUST     | NHS ENGLAND MIDLANDS                |       14083 |     6651 |   52.8                    | RED
 RTP      | SURREY AND SUSSEX HEALTHCARE NHS TRUST            | NHS ENGLAND SOUTH EAST              |       10583 |     4778 |   54.9                    | RED
 RBL      | WIRRAL UNIVERSITY TEACHING HOSPITAL NHS FDN TRUST |  NHS ENGLAND NORTH WEST             |       11406 |     4457 |   60.9                    | RED
 RJR      | COUNTESS OF CHESTER HOSPITAL NHS FDN TRUST        | NHS ENGLAND NORTH WEST              |        8089 |     3156 |   61.0                    | RED
 RBD      | DORSET COUNTY HOSPITAL NHS FOUNDATION TRUST       | NHS ENGLAND SOUTH WEST              |        4613 |     1791 |   61.2                    | RED
 RN5      | HAMPSHIRE HOSPITALS NHS FOUNDATION TRUST          | NHS ENGLAND SOUTH EAST              |       15212 |     5691 |   62.6                    | RED
 RNN      | NORTH CUMBRIA INTEGRATED CARE NHS FDN TRUST       | NHS ENGLAND NORTH EAST AND YORKS    |       11161 |     4172 |   62.6                    | RED
(188 rows total) */


-- Notes
-- COALESCE handles NULL counts; ::numeric forces decimal division; NULLIF avoids divide-by-zero.
-- RAG thresholds and KPI definitions are documented in tableau/DASHBOARD_SPEC.md.

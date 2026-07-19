WITH national_breach_rates AS (
    SELECT
        CASE
        WHEN EXTRACT(MONTH FROM period) IN (12, 1, 2) THEN 'Winter'
        WHEN EXTRACT(MONTH FROM period) IN (6, 7, 8) THEN 'Summer'
        ELSE 'Others'
        END AS season,
        SUM(over_4hrs_type_1)::numeric/NULLIF(SUM(ae_attendances_type_1),0)
        AS type_1_4h_breach_rate,
        SUM(over_4hrs_type_2)::numeric/NULLIF(SUM(ae_attendances_type_2),0) 
        AS type_2_4h_breach_rate,
        SUM(over_4hrs_other_dept)::numeric/NULLIF(SUM(ae_attendances_other_dept),0)
        AS other_dept_4h_breach_rate
    FROM ae_monthly
    GROUP BY season
)  
SELECT
    season,
    to_char(type_1_4h_breach_rate*100, '999.99%') AS type_1_4h_breach_rate,
    to_char(type_2_4h_breach_rate*100, '999.99%') AS type_2_4h_breach_rate,
    to_char(other_dept_4h_breach_rate*100, '999.99%') AS other_dept_4h_breach_rate
FROM national_breach_rates
ORDER BY season;

/*
 season | type_1_4h_breach_rate | type_2_4h_breach_rate | other_dept_4h_breach_rate 
--------+-----------------------+-----------------------+---------------------------
 Others |   39.11%              |    4.53%              |    2.98%
 Summer |   38.09%              |    4.40%              |    2.76%
 Winter |   41.52%              |    4.41%              |    3.00%
*/
WITH national_breach_rates AS (
    SELECT
        period,
        SUM(over_4hrs_type_1)::numeric/NULLIF(SUM(ae_attendances_type_1),0)
        AS type_1_4h_breach_rate,
        SUM(over_4hrs_type_2)::numeric/NULLIF(SUM(ae_attendances_type_2),0) 
        AS type_2_4h_breach_rate,
        SUM(over_4hrs_other_dept)::numeric/NULLIF(SUM(ae_attendances_other_dept),0)
        AS other_dept_4h_breach_rate
    FROM ae_monthly
    GROUP BY period
)  
SELECT
    period,
    to_char(type_1_4h_breach_rate*100, '999.99%') AS type_1_4h_breach_rate,
    to_char(type_2_4h_breach_rate*100, '999.99%') AS type_2_4h_breach_rate,
    to_char(other_dept_4h_breach_rate*100, '999.99%') AS other_dept_4h_breach_rate,
    CASE WHEN
    type_1_4h_breach_rate > type_2_4h_breach_rate AND type_1_4h_breach_rate > other_dept_4h_breach_rate 
    THEN 'Type 1 Breach rate highest'
    WHEN type_2_4h_breach_rate > type_1_4h_breach_rate AND type_2_4h_breach_rate > other_dept_4h_breach_rate 
    THEN 'Type 2 Breach rate highest'
    WHEN other_dept_4h_breach_rate > type_1_4h_breach_rate AND other_dept_4h_breach_rate > type_2_4h_breach_rate 
    THEN 'Other Dept Breach rate highest' 
    ELSE 'No single breach rate is highest'
    END AS comparison_result
FROM national_breach_rates
ORDER BY period;

/*
  period   | type_1_4h_breach_rate | type_2_4h_breach_rate | other_dept_4h_breach_rate |     comparison_result      
------------+-----------------------+-----------------------+---------------------------+----------------------------
 2025-04-01 |   40.21%              |    4.53%              |    2.99%                  | Type 1 Breach rate highest
 2025-05-01 |   39.17%              |    4.49%              |    2.75%                  | Type 1 Breach rate highest
 2025-06-01 |   38.65%              |    3.99%              |    3.08%                  | Type 1 Breach rate highest
 2025-07-01 |   37.30%              |    4.59%              |    2.79%                  | Type 1 Breach rate highest
 2025-08-01 |   38.34%              |    4.63%              |    2.38%                  | Type 1 Breach rate highest
 2025-09-01 |   39.23%              |    4.23%              |    2.80%                  | Type 1 Breach rate highest
 2025-10-01 |   40.14%              |    5.29%              |    3.18%                  | Type 1 Breach rate highest
 2025-11-01 |   39.90%              |    4.95%              |    3.40%                  | Type 1 Breach rate highest
 2025-12-01 |   40.66%              |    4.28%              |    3.22%                  | Type 1 Breach rate highest
 2026-01-01 |   42.96%              |    4.90%              |    3.03%                  | Type 1 Breach rate highest
 2026-02-01 |   40.88%              |    4.01%              |    2.73%                  | Type 1 Breach rate highest
 2026-03-01 |   36.11%              |    3.71%              |    2.77%                  | Type 1 Breach rate highest
(12 rows)
*/
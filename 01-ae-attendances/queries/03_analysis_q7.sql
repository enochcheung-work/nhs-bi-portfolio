WITH provider_breach_rates AS (
    SELECT
        org_name,
        SUM(
            COALESCE(ae_attendances_type_1, 0) 
            + COALESCE(ae_attendances_type_2, 0) 
            + COALESCE(ae_attendances_other_dept, 0)
        )AS ae_attendances_total,
        SUM(
            COALESCE(over_4hrs_type_1, 0) 
            + COALESCE(over_4hrs_type_2, 0) 
            + COALESCE(over_4hrs_other_dept, 0)
        )::numeric
        /NULLIF(SUM(
            COALESCE(ae_attendances_type_1, 0) 
            + COALESCE(ae_attendances_type_2, 0) 
            + COALESCE(ae_attendances_other_dept, 0)
        ), 0) 
        AS "breach_rate" 
    FROM ae_monthly
    GROUP BY org_name
),
ranked_providers AS (
    SELECT
        org_name,
        "breach_rate",
        ae_attendances_total,
        ROW_NUMBER() OVER (ORDER BY ae_attendances_total DESC) AS volume_rank_desc,
        ROW_NUMBER() OVER (ORDER BY ae_attendances_total ASC) AS volume_rank_asc
    FROM provider_breach_rates
    WHERE ae_attendances_total > 0
)  
SELECT
    (SUM(CASE WHEN volume_rank_desc <= 30 THEN ae_attendances_total ELSE 0 END)
    - SUM(CASE WHEN volume_rank_asc <= 30 THEN ae_attendances_total ELSE 0 END)) AS top30_vs_bottom30_volume_diff,
    (AVG(CASE WHEN volume_rank_desc <= 30  THEN "breach_rate" END)
    - AVG(CASE WHEN volume_rank_asc <= 30 THEN "breach_rate" END)) AS top30_vs_bottom30_breach_rate_diff
FROM ranked_providers;

/* top30_vs_bottom30_volume_diff | top30_vs_bottom30_breach_rate_diff 
-------------------------------+------------------------------------
                       9921404 |         0.248843305929574995679333

notes
add ae_attendances_total > 0 to avoid zero division error for breach_rate calculation
*/
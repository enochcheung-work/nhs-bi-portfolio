--What is each provider's 4-hour breach rate (breaches ÷ attendances)? Who's worst?
SELECT
    org_name,
    SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)) as ae_attendances_total,
    SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0)) as over_4hrs_total,
    SUM(COALESCE(over_4hrs_type_1, 0) + COALESCE(over_4hrs_type_2, 0) + COALESCE(over_4hrs_other_dept, 0))::numeric
    /NULLIF(SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)), 0) AS "4-hour breach rate"
FROM ae_monthly
GROUP by org_name
HAVING SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)) > 0
ORDER by "4-hour breach rate" DESC
LIMIT 10;

-- Notes
-- COALESCE to handle NULL values
-- ::numeric to ensure decimal division, preventing 0 from integer division
-- NULLIF to avoid the division by zero error when calculating the breach rate
--Top 5 A&E providers by total attendaces
SELECT
    org_name,
    SUM(ae_attendances_type_1 + ae_attendances_type_2 + ae_attendances_other_dept) AS total_attendances
FROM ae_monthly
GROUP BY org_name
ORDER BY total_attendances DESC
LIMIT 5;

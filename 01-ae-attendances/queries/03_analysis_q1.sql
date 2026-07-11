-- Which 10 providers had the most attendances last month?
SELECT 
    org_name, 
    SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)) as ae_attendances_total 
FROM ae_monthly 
GROUP BY org_name 
ORDER BY ae_attendances_total DESC 
LIMIT 10;



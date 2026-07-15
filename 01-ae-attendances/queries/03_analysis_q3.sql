--Convert period column from text to date format
ALTER TABLE ae_monthly 
ALTER COLUMN period TYPE DATE 
USING to_date(split_part(period, '-', 2) || ' ' || split_part(period, '-', 3), 'Month YYYY');

-- Q3:National monthly attendance trend over 12 months — is demand growing?
SELECT 
    period,
    SUM(COALESCE(ae_attendances_type_1, 0) + COALESCE(ae_attendances_type_2, 0) + COALESCE(ae_attendances_other_dept, 0)) as ae_attendances_total 
FROM ae_monthly
GROUP BY period
ORDER BY period

/*
   period   | ae_attendances_total 
------------+----------------------
 2025-04-01 |              2209687
 2025-05-01 |              2309298
 2025-06-01 |              2268166
 2025-07-01 |              2320374
 2025-08-01 |              2182723
 2025-09-01 |              2227502
 2025-10-01 |              2317742
 2025-11-01 |              2263562
 2025-12-01 |              2239924
 2026-01-01 |              2235696
 2026-02-01 |              2043572
 2026-03-01 |              2351347
(12 rows)
*/
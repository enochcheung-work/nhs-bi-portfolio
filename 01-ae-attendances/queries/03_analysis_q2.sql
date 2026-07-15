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

/*                      org_name                         | ae_attendances_total | over_4hrs_total |   4-hour breach rate   
----------------------------------------------------------+----------------------+-----------------+------------------------
 EAST CHESHIRE NHS TRUST                                  |                 4365 |            2215 | 0.50744558991981672394
 THE SHREWSBURY AND TELFORD HOSPITAL NHS TRUST            |                14083 |            6651 | 0.47227153305403678194
 SURREY AND SUSSEX HEALTHCARE NHS TRUST                   |                10583 |            4778 | 0.45147878673344042332
 WIRRAL UNIVERSITY TEACHING HOSPITAL NHS FOUNDATION TRUST |                11406 |            4457 | 0.39075924951779765036
 COUNTESS OF CHESTER HOSPITAL NHS FOUNDATION TRUST        |                 8089 |            3156 | 0.39015947583137594264
 DORSET COUNTY HOSPITAL NHS FOUNDATION TRUST              |                 4613 |            1791 | 0.38825059614133969217
 HAMPSHIRE HOSPITALS NHS FOUNDATION TRUST                 |                15212 |            5691 | 0.37411254272942413884
 NORTH CUMBRIA INTEGRATED CARE NHS FOUNDATION TRUST       |                11161 |            4172 | 0.37380163067825463668
 ROYAL UNITED HOSPITALS BATH NHS FOUNDATION TRUST         |                 9444 |            3528 | 0.37357052096569250318
 MID CHESHIRE HOSPITALS NHS FOUNDATION TRUST              |                10728 |            3954 | 0.36856823266219239374
(10 rows)*/


-- Notes
-- COALESCE to handle NULL values
-- ::numeric to ensure decimal division, preventing 0 from integer division
-- NULLIF to avoid the division by zero error when calculating the breach rate
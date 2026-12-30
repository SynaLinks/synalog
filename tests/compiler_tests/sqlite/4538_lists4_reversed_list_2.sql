-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      JSON_ARRAY(1, 2, 3) AS l
   UNION ALL
  
    SELECT
      2 AS k,
      JSON_ARRAY() AS l
   UNION ALL
  
    SELECT
      3 AS k,
      JSON_ARRAY(7) AS l
   UNION ALL
  
    SELECT
      4 AS k,
      JSON_ARRAY(5, 5, 9, 1) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ArgMin(x_4.value, (CASE WHEN TYPEOF(- (x_4.value)) = 'real' AND TYPEOF(x_4.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - (x_4.value) END), null) AS s
FROM
  t_3_L AS t_0_L, JSON_EACH(t_0_L.l) as x_4
WHERE
  (t_0_L.k = 2);
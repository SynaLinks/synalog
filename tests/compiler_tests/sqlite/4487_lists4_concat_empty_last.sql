-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM (
  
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
  t_0_L.k AS k,
  (CASE WHEN (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(t_0_L.l)) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(t_0_L.l)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(t_0_L.l)) - (1) END) < 0 THEN NULL ELSE JSON_EXTRACT(t_0_L.l, '$[' || (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(t_0_L.l)) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(t_0_L.l)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(t_0_L.l)) - (1) END) || ']') END) AS v
FROM
  t_1_L AS t_0_L ORDER BY k NULLS LAST;
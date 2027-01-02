-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ARRAY[1, 2, 3] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(ARRAY[] AS ARRAY<INT64>) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      ARRAY[7] AS l
   UNION ALL
  
    SELECT
      4 AS k,
      ARRAY[5, 5, 9, 1] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  (CASE WHEN ((ARRAY_LENGTH(ARRAY_CONCAT(t_0_L.l, ARRAY[1, 2]))) - (1)) < 0 THEN NULL ELSE ARRAY_CONCAT(t_0_L.l, ARRAY[1, 2])[SAFE_OFFSET(((ARRAY_LENGTH(ARRAY_CONCAT(t_0_L.l, ARRAY[1, 2]))) - (1)))] END) AS v
FROM
  t_1_L AS t_0_L ORDER BY k NULLS LAST;
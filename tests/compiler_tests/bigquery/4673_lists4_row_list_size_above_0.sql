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
   UNION ALL
  
    SELECT
      5 AS k,
      CAST(null AS ARRAY<INT64>) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  ARRAY_LENGTH((SELECT
  ARRAY_AGG(x_4) AS synalog_value
FROM
  UNNEST(t_0_L.l) as x_4
WHERE
  (x_4 > 0))) AS v
FROM
  t_1_L AS t_0_L ORDER BY k NULLS LAST;
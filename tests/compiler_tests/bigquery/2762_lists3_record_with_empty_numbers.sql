-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      STRUCT(ARRAY[1, 2] AS xs) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      STRUCT(CAST(ARRAY[] AS ARRAY<INT64>) AS xs) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.k AS k,
  ARRAY_LENGTH(t_0_R.r.xs) AS n
FROM
  t_1_R AS t_0_R ORDER BY k NULLS LAST;
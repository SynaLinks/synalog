-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      STRUCT(CAST(ARRAY[] AS ARRAY<INT64>) AS l, "a" AS n) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      STRUCT(ARRAY[7, 8] AS l, "b" AS n) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.k AS k,
  t_0_R.r.n AS n,
  ARRAY_LENGTH(t_0_R.r.l) AS c
FROM
  t_1_R AS t_0_R ORDER BY k NULLS LAST;
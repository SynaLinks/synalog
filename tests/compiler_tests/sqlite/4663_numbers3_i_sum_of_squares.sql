-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_X AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      17 AS x
   UNION ALL
  
    SELECT
      2 AS k,
      -17 AS x
   UNION ALL
  
    SELECT
      3 AS k,
      4 AS x
   UNION ALL
  
    SELECT
      4 AS k,
      0 AS x
   UNION ALL
  
    SELECT
      5 AS k,
      null AS x
   UNION ALL
  
    SELECT
      6 AS k,
      3000000000 AS x
   UNION ALL
  
    SELECT
      7 AS k,
      -1 AS x
   UNION ALL
  
    SELECT
      8 AS k,
      9 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM((CASE WHEN TYPEOF((t_0_X.x) * (t_0_X.x)) = 'real' AND TYPEOF(t_0_X.x) = 'integer' AND TYPEOF(t_0_X.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_X.x) * (t_0_X.x) END)) AS s
FROM
  t_1_X AS t_0_X;
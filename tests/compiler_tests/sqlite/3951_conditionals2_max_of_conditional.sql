-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      5 AS x,
      'a' AS s
   UNION ALL
  
    SELECT
      2 AS k,
      -3 AS x,
      null AS s
   UNION ALL
  
    SELECT
      3 AS k,
      0 AS x,
      'c' AS s
   UNION ALL
  
    SELECT
      4 AS k,
      null AS x,
      'd' AS s
   UNION ALL
  
    SELECT
      5 AS k,
      12 AS x,
      null AS s
   UNION ALL
  
    SELECT
      6 AS k,
      7 AS x,
      'f' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  MAX(CASE WHEN (V.x > 0) THEN (CASE WHEN TYPEOF((V.x) * (2)) = 'real' AND TYPEOF(V.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (V.x) * (2) END) ELSE (CASE WHEN TYPEOF((V.x) - (1)) = 'real' AND TYPEOF(V.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (V.x) - (1) END) END) AS m
FROM
  t_0_V AS V;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      3 AS x,
      'ab' AS s
   UNION ALL
  
    SELECT
      2 AS k,
      -4 AS x,
      'hello' AS s
   UNION ALL
  
    SELECT
      3 AS k,
      0 AS x,
      '' AS s
   UNION ALL
  
    SELECT
      4 AS k,
      null AS x,
      'x' AS s
   UNION ALL
  
    SELECT
      5 AS k,
      12 AS x,
      null AS s
   UNION ALL
  
    SELECT
      6 AS k,
      7 AS x,
      'seven' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.k AS k,
  CASE WHEN ((CASE WHEN TYPEOF((t_0_V.x) * (t_0_V.x)) = 'real' AND TYPEOF(t_0_V.x) = 'integer' AND TYPEOF(t_0_V.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_V.x) * (t_0_V.x) END) IS null) THEN 'none' ELSE SYNALOG_NUMBER_TEXT((CASE WHEN TYPEOF((t_0_V.x) * (t_0_V.x)) = 'real' AND TYPEOF(t_0_V.x) = 'integer' AND TYPEOF(t_0_V.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_V.x) * (t_0_V.x) END)) END AS v
FROM
  t_1_V AS t_0_V ORDER BY k NULLS LAST;
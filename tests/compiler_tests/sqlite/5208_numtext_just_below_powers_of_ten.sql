-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      0 AS k,
      (CAST(7999999999999995 AS REAL) / 8) AS x
   UNION ALL
  
    SELECT
      1 AS k,
      (CAST(6399999999999997 AS REAL) / 64) AS x
   UNION ALL
  
    SELECT
      2 AS k,
      0.0999999999999999 AS x
   UNION ALL
  
    SELECT
      3 AS k,
      (CAST(5497558138879999 AS REAL) / 549755813888) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  SYNALOG_NUMBER_TEXT(V.x) AS t
FROM
  t_0_V AS V ORDER BY k NULLS LAST;
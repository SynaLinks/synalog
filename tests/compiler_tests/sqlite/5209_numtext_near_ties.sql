-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      0 AS k,
      342547.0843250365 AS x
   UNION ALL
  
    SELECT
      1 AS k,
      178363692780.0495 AS x
   UNION ALL
  
    SELECT
      2 AS k,
      35538.78039574375 AS x
   UNION ALL
  
    SELECT
      3 AS k,
      (-(CAST(548365390145755 AS REAL) / 4294967296)) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  SYNALOG_NUMBER_TEXT(V.x) AS t
FROM
  t_0_V AS V ORDER BY k NULLS LAST;
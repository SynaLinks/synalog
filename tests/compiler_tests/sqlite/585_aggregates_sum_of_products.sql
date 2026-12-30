-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      2 AS p,
      3 AS q
   UNION ALL
  
    SELECT
      1 AS p,
      5 AS q
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM((CASE WHEN TYPEOF((V.p) * (V.q)) = 'real' AND TYPEOF(V.p) = 'integer' AND TYPEOF(V.q) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (V.p) * (V.q) END)) AS t
FROM
  t_0_V AS V;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      1 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  AVG((CAST(V.a AS FLOAT64) / NULLIF(V.b, 0))) AS r
FROM
  t_0_V AS V;
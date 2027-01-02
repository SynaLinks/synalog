-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      2.5 AS x
   UNION ALL
  
    SELECT
      1000000 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  MAX((CAST((CAST(t_0_V.x AS REAL) * (t_0_V.x)) AS REAL) * (2.5))) AS v
FROM
  t_1_V AS t_0_V;
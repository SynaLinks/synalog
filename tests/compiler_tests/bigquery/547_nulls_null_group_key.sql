-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      CAST(null AS INT64) AS g,
      1 AS x
   UNION ALL
  
    SELECT
      CAST(null AS INT64) AS g,
      2 AS x
   UNION ALL
  
    SELECT
      1 AS g,
      3 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  SUM(1) AS n
FROM
  t_0_V AS V
GROUP BY g ORDER BY g nulls first;
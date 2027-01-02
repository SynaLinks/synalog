-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_G AS (SELECT * FROM (
  
    SELECT
      9223372036854775806 AS x
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM(G.x) AS t
FROM
  t_0_G AS G;
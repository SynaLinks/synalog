-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      CAST(null AS INT64) AS v
   UNION ALL
  
    SELECT
      7 AS v
   UNION ALL
  
    SELECT
      3 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  MAX(t_0_V.v) AS m
FROM
  t_1_V AS t_0_V;
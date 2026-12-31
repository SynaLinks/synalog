-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      JSON_OBJECT('a', 1) AS r
   UNION ALL
  
    SELECT
      JSON_OBJECT('a', 1) AS r
  
) AS UNUSED_TABLE_NAME  ),
t_0_D AS (SELECT
  V.r AS r
FROM
  t_1_V AS V
GROUP BY V.r COLLATE SYNALOG_JSON)
SELECT
  SUM(1) AS n
FROM
  t_0_D AS D;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

ATTACH DATABASE ':memory:' AS synalog_home;

DROP TABLE IF EXISTS synalog_home.Order_table;
CREATE TABLE synalog_home.Order_table AS WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      2 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.x AS x
FROM
  t_0_V AS V;

-- Interacting with table synalog_home.Order_table

SELECT
  t_0_Order.x AS x
FROM
  synalog_home.Order_table AS t_0_Order ORDER BY x NULLS LAST;
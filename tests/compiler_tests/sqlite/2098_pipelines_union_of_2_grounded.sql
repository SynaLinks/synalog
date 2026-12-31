-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

ATTACH DATABASE ':memory:' AS synalog_home;

DROP TABLE IF EXISTS synalog_home.W;
CREATE TABLE synalog_home.W AS WITH t_0_W_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      x_3.value AS x
    FROM
      JSON_EACH(JSON_ARRAY(0, 1)) as x_3
   UNION ALL
  
    SELECT
      x_5.value AS x
    FROM
      JSON_EACH(JSON_ARRAY(2, 3)) as x_5
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W_MultBodyAggAux.x AS x
FROM
  t_0_W_MultBodyAggAux AS W_MultBodyAggAux
GROUP BY W_MultBodyAggAux.x;

-- Interacting with table synalog_home.W

SELECT
  SUM(1) AS n
FROM
  synalog_home.W AS W;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

ATTACH DATABASE ':memory:' AS synalog_home;

DROP TABLE IF EXISTS synalog_home.P;
CREATE TABLE synalog_home.P AS WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      5 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  DistinctListAgg(T.x) AS "some",
  DistinctListAgg(T.i) AS "all"
FROM
  t_0_T AS T;

-- Interacting with table synalog_home.P

SELECT * FROM (
SELECT
  P."some" AS "some",
  P."all" AS "all",
  JSON_ARRAY(1, 2) AS known
FROM
  synalog_home.P AS P
) AS UNUSED_TABLE_NAME ORDER BY "some" IS NULL ASC, "some" COLLATE SYNALOG_JSON ASC;
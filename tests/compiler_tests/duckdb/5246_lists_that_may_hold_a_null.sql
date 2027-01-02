-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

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
  ARRAY_AGG(DISTINCT T.x ORDER BY T.x) AS "some",
  ARRAY_AGG(DISTINCT T.i ORDER BY T.i) AS "all"
FROM
  t_0_T AS T;

-- Interacting with table synalog_home.P

SELECT * FROM (
SELECT
  P."some" AS "some",
  P."all" AS "all",
  [1, 2] AS known
FROM
  synalog_home.P AS P
) AS UNUSED_TABLE_NAME ORDER BY "some" IS NULL ASC, "some" ASC;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_S1 AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      1 AS v
   UNION ALL
  
    SELECT
      'a' AS g,
      2 AS v
   UNION ALL
  
    SELECT
      'b' AS g,
      4 AS v
  
) AS UNUSED_TABLE_NAME  ),
t_0_R0 AS (SELECT
  S1.g AS g,
  SUM(S1.v) AS t
FROM
  t_1_S1 AS S1
GROUP BY S1.g)
SELECT
  R0.g AS g,
  R0.t AS t
FROM
  t_0_R0 AS R0 ORDER BY g;
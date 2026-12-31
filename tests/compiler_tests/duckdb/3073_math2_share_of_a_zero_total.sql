-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_3_T AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      0 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      3 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_M AS (SELECT
  t_2_T.g AS g,
  MIN(t_2_T.x) AS m
FROM
  t_3_T AS t_2_T
GROUP BY t_2_T.g),
t_4_S AS (SELECT
  t_5_T.g AS g,
  SUM(t_5_T.x) AS t
FROM
  t_3_T AS t_5_T
GROUP BY t_5_T.g)
SELECT
  t_0_M.g AS g,
  ((t_0_M.m) / NULLIF(S.t, 0)) AS share
FROM
  t_1_M AS t_0_M, t_4_S AS S
WHERE
  (S.g = t_0_M.g) ORDER BY g;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      {m: 2.0E0, xs: [1, 2]} AS r
   UNION ALL
  
    SELECT
      2 AS id,
      {m: null, xs: []} AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.id AS id,
  LEN(t_0_R.r.xs) AS n,
  t_0_R.r.m AS m
FROM
  t_1_R AS t_0_R ORDER BY id;
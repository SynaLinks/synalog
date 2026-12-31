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
      {name: 'a', tags: ['x', 'y']} AS r
   UNION ALL
  
    SELECT
      2 AS id,
      {name: 'b', tags: []} AS r
   UNION ALL
  
    SELECT
      3 AS id,
      {name: 'c', tags: ['y']} AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.id AS id,
  (CASE WHEN t_0_R.r.tags IS NOT NULL AND '+' IS NOT NULL THEN COALESCE(ARRAY_TO_STRING(t_0_R.r.tags, '+'), '') END) AS s
FROM
  t_1_R AS t_0_R ORDER BY id, s;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_S AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ['a', 'b'] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      [] AS l
   UNION ALL
  
    SELECT
      3 AS k,
      null AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_S.k AS k,
  (CASE WHEN t_0_S.l IS NOT NULL AND '+' IS NOT NULL THEN COALESCE(ARRAY_TO_STRING(t_0_S.l, '+'), '') END) AS s
FROM
  t_1_S AS t_0_S ORDER BY k;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_B AS (SELECT * FROM (
  
    SELECT
      'b' AS t
   UNION ALL
  
    SELECT
      'c' AS t
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
  
    SELECT
      'a' AS s
   UNION ALL
  
    SELECT
      B.t AS s
    FROM
      t_0_B AS B
  
) AS UNUSED_TABLE_NAME  ORDER BY s ;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_N AS (SELECT * FROM (
  
    SELECT
      1 AS x,
      'a' AS s
   UNION ALL
  
    SELECT
      2 AS x,
      'b' AS s
   UNION ALL
  
    SELECT
      3 AS x,
      'c' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
  
    SELECT
      N.x AS x,
      N.s AS s
    FROM
      t_0_N AS N
    WHERE
      (1 = N.x)
   UNION ALL
  
    SELECT
      N.x AS x,
      N.s AS s
    FROM
      t_0_N AS N
    WHERE
      (2 = N.x)
  
) AS UNUSED_TABLE_NAME  ORDER BY x ;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      'xa' AS s,
      'q' AS t
   UNION ALL
  
    SELECT
      2 AS n,
      'b' AS s,
      'xy' AS t
   UNION ALL
  
    SELECT
      3 AS n,
      'c' AS s,
      'd' AS t
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.n AS n,
  V.s AS s,
  V.t AS t
FROM
  t_0_V AS V ORDER BY n;
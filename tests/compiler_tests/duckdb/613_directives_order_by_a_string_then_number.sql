-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'b' AS s,
      3 AS n
   UNION ALL
  
    SELECT
      'a' AS s,
      1 AS n
   UNION ALL
  
    SELECT
      'a' AS s,
      2 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.s AS s,
  V.n AS n
FROM
  t_0_V AS V ORDER BY s, n desc;
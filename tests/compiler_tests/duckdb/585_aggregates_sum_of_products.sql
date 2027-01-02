-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      2 AS p,
      3 AS q
   UNION ALL
  
    SELECT
      1 AS p,
      5 AS q
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM(((V.p) * (V.q))) AS t
FROM
  t_0_V AS V;
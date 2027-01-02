-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_N AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      {a: 'x', b: 1} AS r
   UNION ALL
  
    SELECT
      2 AS k,
      {a: null, b: 2} AS r
   UNION ALL
  
    SELECT
      3 AS k,
      {a: 'z', b: null} AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  N.k AS k,
  COALESCE(N.r.b, 0) AS b
FROM
  t_0_N AS N ORDER BY k;
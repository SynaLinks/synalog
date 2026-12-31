-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_B AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      [] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      ['a', 'b'] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  B.k AS k,
  LEN(B.l) AS n
FROM
  t_0_B AS B ORDER BY k;
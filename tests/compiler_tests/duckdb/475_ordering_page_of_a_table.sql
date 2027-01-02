-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      'd' AS k,
      4 AS v
   UNION ALL
  
    SELECT
      'a' AS k,
      1 AS v
   UNION ALL
  
    SELECT
      'c' AS k,
      3 AS v
   UNION ALL
  
    SELECT
      'b' AS k,
      2 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  T.k AS k,
  T.v AS v
FROM
  t_0_T AS T ORDER BY k;
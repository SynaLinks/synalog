-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_R AS (SELECT * FROM (
  
    SELECT
      'b' AS k,
      3 AS v
   UNION ALL
  
    SELECT
      'a' AS k,
      1 AS v
   UNION ALL
  
    SELECT
      'a' AS k,
      2 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  R.k AS k,
  R.v AS v
FROM
  t_0_R AS R ORDER BY k, v DESC;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'g' AS g,
      null AS s
   UNION ALL
  
    SELECT
      'h' AS g,
      null AS s
   UNION ALL
  
    SELECT
      'h' AS g,
      'x' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  GROUP_CONCAT(V.s) AS s
FROM
  t_0_V AS V
GROUP BY V.g ORDER BY g;
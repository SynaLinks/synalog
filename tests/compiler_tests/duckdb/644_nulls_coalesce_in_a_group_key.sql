-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      null AS g
   UNION ALL
  
    SELECT
      null AS g
   UNION ALL
  
    SELECT
      'x' AS g
  
) AS UNUSED_TABLE_NAME  )
SELECT
  COALESCE(V.g, 'none') AS k,
  SUM(1) AS n
FROM
  t_0_V AS V
GROUP BY COALESCE(V.g, 'none') ORDER BY k;
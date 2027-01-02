-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      [3, 4] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      [] AS l
   UNION ALL
  
    SELECT
      3 AS k,
      [5] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F.k AS k,
  SUM(x_3.unnested_pod) AS t
FROM
  t_0_F AS F, (select unnest(F.l) as unnested_pod) as x_3
GROUP BY F.k ORDER BY k;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_U AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      null AS s
   UNION ALL
  
    SELECT
      x_6.unnested_pod AS k,
      CASE WHEN (x_6.unnested_pod = 2) THEN 'b' ELSE 'c' END AS s
    FROM
      (select unnest([2, 3]) as unnested_pod) as x_6
  
) AS UNUSED_TABLE_NAME  )
SELECT
  U.k AS k,
  U.s AS s
FROM
  t_0_U AS U ORDER BY k;
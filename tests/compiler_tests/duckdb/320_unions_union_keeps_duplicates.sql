-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_U AS (SELECT * FROM (
  
    SELECT
      x_1.unnested_pod AS x
    FROM
      (select unnest([1, 2]) as unnested_pod) as x_1
   UNION ALL
  
    SELECT
      x_3.unnested_pod AS x
    FROM
      (select unnest([2, 3]) as unnested_pod) as x_3
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM(1) AS n
FROM
  t_0_U AS U;
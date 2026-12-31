-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT * FROM (
  
    SELECT
      1 AS x
    FROM
      (select unnest([1, 3, 5]) as unnested_pod) as x_3
    WHERE
      (x_3.unnested_pod = 1)
   UNION ALL
  
    SELECT
      5 AS x
    FROM
      (select unnest([1, 3, 5]) as unnested_pod) as x_3
    WHERE
      (x_3.unnested_pod = 5)
  
) AS UNUSED_TABLE_NAME  ORDER BY x ;
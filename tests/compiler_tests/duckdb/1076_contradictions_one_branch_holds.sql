-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT * FROM (
  
    SELECT
      3 AS x
    FROM
      (select unnest([1, 3, 7]) as unnested_pod) as x_3
    WHERE
      (3 < 0) AND
      (x_3.unnested_pod = 3)
   UNION ALL
  
    SELECT
      3 AS x
    FROM
      (select unnest([1, 3, 7]) as unnested_pod) as x_3
    WHERE
      (3 > 1) AND
      (x_3.unnested_pod = 3)
  
) AS UNUSED_TABLE_NAME  ;
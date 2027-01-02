-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT * FROM (
  
    SELECT
      'and' AS test_name,
      x_5.unnested_pod AS x
    FROM
      (select unnest(Range(10)) as unnested_pod) as x_5
    WHERE
      ((x_5.unnested_pod > 2) AND (x_5.unnested_pod < 7))
   UNION ALL
  
    SELECT
      'complex' AS test_name,
      x_5.unnested_pod AS x
    FROM
      (select unnest(Range(10)) as unnested_pod) as x_5
    WHERE
      (((x_5.unnested_pod > 2) AND (x_5.unnested_pod < 4)) OR ((x_5.unnested_pod > 6) AND (x_5.unnested_pod < 9)))
  
) AS UNUSED_TABLE_NAME  ORDER BY test_name, x ;
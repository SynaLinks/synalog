-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  (SELECT
  SUM((CASE WHEN x_5.unnested_pod = 0 THEN 1 ELSE NULL END)) AS synalog_value
FROM
  (select unnest([0]) as unnested_pod) as x_5, (select unnest([1, 2, 3]) as unnested_pod) as x_7, (select unnest([2, 3, 4]) as unnested_pod) as x_9
WHERE
  (x_9.unnested_pod = x_7.unnested_pod)) AS n;
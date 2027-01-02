-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  (SELECT
  SUM((CASE WHEN x_4.unnested_pod = 0 THEN x_6.unnested_pod ELSE NULL END)) AS synalog_value
FROM
  (select unnest([0]) as unnested_pod) as x_4, (select unnest([1, 2, 3]) as unnested_pod) as x_6
WHERE
  (x_6.unnested_pod > 1)) AS t;
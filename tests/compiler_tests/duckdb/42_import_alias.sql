-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_15.unnested_pod AS x,
  ((x_15.unnested_pod) * (2)) AS doubled,
  ((x_15.unnested_pod) * (x_15.unnested_pod)) AS squared
FROM
  (select unnest([5, 6, 7]) as unnested_pod) as x_15 ORDER BY x;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_11.unnested_pod AS x,
  ((x_11.unnested_pod) * (x_11.unnested_pod)) AS sq
FROM
  (select unnest(Range(5)) as unnested_pod) as x_11 ORDER BY x;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  CASE WHEN (x_7.unnested_pod < 0) THEN -1 ELSE 1 END AS s,
  x_7.unnested_pod AS x
FROM
  (select unnest([5, -5]) as unnested_pod) as x_7 ORDER BY x;
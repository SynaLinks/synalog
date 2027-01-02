-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_4.unnested_pod AS x,
  CASE WHEN (x_4.unnested_pod < 0) THEN 'neg' WHEN (x_4.unnested_pod = 0) THEN 'zero' ELSE 'pos' END AS s
FROM
  (select unnest([3, -2, 0]) as unnested_pod) as x_4 ORDER BY x;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_8.unnested_pod AS x,
  CASE WHEN (x_8.unnested_pod > 7) THEN 'very_high' WHEN (x_8.unnested_pod > 4) THEN 'high' WHEN (x_8.unnested_pod > 1) THEN 'medium' ELSE 'low' END AS cat
FROM
  (select unnest(Range(10)) as unnested_pod) as x_8 ORDER BY x;
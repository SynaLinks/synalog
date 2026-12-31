-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_4.unnested_pod AS x,
  CASE WHEN (x_4.unnested_pod > 100) THEN 'large' WHEN (x_4.unnested_pod > 10) THEN 'medium' ELSE 'small' END AS size
FROM
  (select unnest([1, 50, 500]) as unnested_pod) as x_4 ORDER BY x;
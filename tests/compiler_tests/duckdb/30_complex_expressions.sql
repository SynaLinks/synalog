-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_8.unnested_pod AS col0,
  CASE WHEN (x_8.unnested_pod < 3) THEN ((x_8.unnested_pod) * (2)) WHEN (x_8.unnested_pod < 6) THEN ((x_8.unnested_pod) + (10)) ELSE ((((x_8.unnested_pod) * (x_8.unnested_pod))) - (20)) END AS col1
FROM
  (select unnest(Range(10)) as unnested_pod) as x_8 ORDER BY col0;
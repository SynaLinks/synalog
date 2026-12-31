-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_3.unnested_pod AS x,
  CASE WHEN (((x_3.unnested_pod > 1) AND (x_3.unnested_pod < 4)) OR (x_3.unnested_pod = 10)) THEN 1 ELSE 0 END AS y
FROM
  (select unnest([1, 2, 3, 10]) as unnested_pod) as x_3 ORDER BY x;
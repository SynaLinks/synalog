-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_3.unnested_pod AS x
FROM
  (select unnest([5, 6]) as unnested_pod) as x_3
WHERE
  NOT ((CASE WHEN x_3.unnested_pod IS NOT NULL THEN list_contains([5, 6], x_3.unnested_pod) END)) ORDER BY x;
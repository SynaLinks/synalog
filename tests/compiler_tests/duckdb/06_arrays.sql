-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_9.unnested_pod AS c,
  ((CASE WHEN x_9.unnested_pod IS NOT NULL THEN list_contains(['red', 'blue', 'yellow'], x_9.unnested_pod) END)) AS is_primary
FROM
  (select unnest(['red', 'green', 'blue']) as unnested_pod) as x_9 ORDER BY c;
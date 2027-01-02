-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_8.unnested_pod AS score,
  CASE WHEN (x_8.unnested_pod >= 12) THEN 'A' WHEN (x_8.unnested_pod >= 9) THEN 'B' WHEN (x_8.unnested_pod >= 6) THEN 'C' WHEN (x_8.unnested_pod >= 3) THEN 'D' ELSE 'F' END AS letter
FROM
  (select unnest(Range(15)) as unnested_pod) as x_8 ORDER BY score;
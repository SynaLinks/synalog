-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  ((x_2.unnested_pod) % NULLIF(2, 0)) AS k,
  SUM(1) AS n
FROM
  (select unnest([1, 2, 3, 4, 5]) as unnested_pod) as x_2
GROUP BY ((x_2.unnested_pod) % NULLIF(2, 0)) ORDER BY k;
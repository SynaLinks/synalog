-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_5.unnested_pod AS c,
  SUM(x_6.unnested_pod) AS total,
  SUM(1) AS n,
  MAX(x_6.unnested_pod) AS top,
  MIN(x_6.unnested_pod) AS low
FROM
  (select unnest(['a', 'b']) as unnested_pod) as x_5, (select unnest([1, 2]) as unnested_pod) as x_6
GROUP BY x_5.unnested_pod ORDER BY c;
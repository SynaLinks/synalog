-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_Total AS (SELECT
  SUM(x_8.unnested_pod) AS t
FROM
  (select unnest([1, 3]) as unnested_pod) as x_8)
SELECT
  x_5.unnested_pod AS x,
  ((CAST(x_5.unnested_pod AS DOUBLE)) / NULLIF(CAST(Total.t AS DOUBLE), 0)) AS s
FROM
  t_0_Total AS Total, (select unnest([1, 3]) as unnested_pod) as x_5 ORDER BY x;
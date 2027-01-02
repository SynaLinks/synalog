-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_C AS (SELECT
  x_4.unnested_pod AS g,
  SUM(1) AS n
FROM
  (select unnest(['a', 'a', 'a', 'b', 'c', 'c']) as unnested_pod) as x_4
GROUP BY x_4.unnested_pod)
SELECT
  MAX(C.n) AS m
FROM
  t_0_C AS C;
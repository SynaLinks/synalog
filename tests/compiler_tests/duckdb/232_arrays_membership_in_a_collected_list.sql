-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_L AS (SELECT
  ARRAY_AGG(x_8.unnested_pod) AS l
FROM
  (select unnest([1, 3]) as unnested_pod) as x_8)
SELECT
  x_3.unnested_pod AS x
FROM
  t_1_L AS t_0_L, (select unnest(t_0_L.l) as unnested_pod) as x_3, (select unnest([1, 2, 3]) as unnested_pod) as x_5
WHERE
  (x_5.unnested_pod = x_3.unnested_pod) ORDER BY x;
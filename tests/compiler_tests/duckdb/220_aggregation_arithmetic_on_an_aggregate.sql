-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_T AS (SELECT
  SUM(x_4.unnested_pod) AS t
FROM
  (select unnest([1, 2, 3]) as unnested_pod) as x_4)
SELECT
  ((t_0_T.t) * (2)) AS d
FROM
  t_1_T AS t_0_T;
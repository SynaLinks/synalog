-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_1.unnested_pod.a.n AS n,
  x_1.unnested_pod.a.v AS v
FROM
  (select unnest([{a: {n: 'p', v: 1}}, {a: {n: 'q', v: 2}}]) as unnested_pod) as x_1 ORDER BY n;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_1.unnested_pod.p.n AS n,
  x_1.unnested_pod.p.v AS v
FROM
  (select unnest([{p: {n: 'x', v: 1}}, {p: {n: 'y', v: 2}}]) as unnested_pod) as x_1 ORDER BY n;
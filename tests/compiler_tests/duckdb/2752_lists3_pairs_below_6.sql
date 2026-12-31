-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  SUM(1) AS c
FROM
  (select unnest(Range(6)) as unnested_pod) as x_0, (select unnest(Range(6)) as unnested_pod) as x_1
WHERE
  (x_0.unnested_pod < x_1.unnested_pod);
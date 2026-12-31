-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_1.unnested_pod AS s
FROM
  (select unnest([''');ATTACH DATABASE ''x'' AS y;--', 'other']) as unnested_pod) as x_1
WHERE
  (x_1.unnested_pod != 'other');
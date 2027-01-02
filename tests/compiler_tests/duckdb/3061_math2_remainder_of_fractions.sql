-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  ((7.5E0) % NULLIF(2, 0)) AS a,
  - ((7.5E0) % NULLIF(2, 0)) AS b,
  ((5.5E0) % NULLIF(2.5E0, 0)) AS c;
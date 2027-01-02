-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  LEN(SPLIT(',a,', ',')) AS n,
  (CASE WHEN SPLIT(',a,', ',') IS NOT NULL AND ',' IS NOT NULL THEN COALESCE(ARRAY_TO_STRING(SPLIT(',a,', ','), ','), '') END) AS s;
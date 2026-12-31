-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  CAST((CASE WHEN ((-7) < 0) <> ((-2) < 0) THEN CEIL(CAST(-7 AS DOUBLE) / NULLIF(-2, 0)) ELSE FLOOR(CAST(-7 AS DOUBLE) / NULLIF(-2, 0)) END) AS BIGINT) AS v;
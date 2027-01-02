-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  CAST(ROUND(((5) / NULLIF(2, 0))) AS BIGINT) AS a,
  CAST(ROUND(- ((5) / NULLIF(2, 0))) AS BIGINT) AS b,
  CAST(ROUND(3.7E0) AS BIGINT) AS c,
  CAST(ROUND(((9) / NULLIF(4, 0))) AS BIGINT) AS d;
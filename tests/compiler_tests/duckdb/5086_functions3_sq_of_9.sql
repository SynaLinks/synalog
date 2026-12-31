-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  ((9) * (9)) AS s,
  SQRT(((((9) * (9))) + (((4) * (4))))) AS h,
  CASE WHEN (9 > 0) THEN 1 WHEN (9 < 0) THEN -1 ELSE 0 END AS g;
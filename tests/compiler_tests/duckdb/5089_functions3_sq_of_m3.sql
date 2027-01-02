-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  ((-3) * (-3)) AS s,
  SQRT(((((-3) * (-3))) + (((4) * (4))))) AS h,
  CASE WHEN (-3 > 0) THEN 1 WHEN (-3 < 0) THEN -1 ELSE 0 END AS g;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  (CASE WHEN CAST('1' AS BIGINT) < 0 THEN NULL ELSE array_extract([10, 20, 30], CAST(CAST('1' AS BIGINT) + 1 AS BIGINT)) END) AS e,
  (CASE WHEN CAST(ROUND(1.0E0) AS BIGINT) < 0 THEN NULL ELSE array_extract(['a', 'b'], CAST(CAST(ROUND(1.0E0) AS BIGINT) + 1 AS BIGINT)) END) AS f,
  (CASE WHEN CAST(5 AS BIGINT) < 0 THEN NULL ELSE array_extract([1], CAST(CAST(5 AS BIGINT) + 1 AS BIGINT)) END) AS g;
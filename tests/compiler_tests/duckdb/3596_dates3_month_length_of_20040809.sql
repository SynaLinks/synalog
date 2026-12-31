-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  CASE WHEN (CAST(SUBSTR('2004-08-09', 6, 2) AS BIGINT) = 2) THEN CASE WHEN (((((CAST(SUBSTR('2004-08-09', 1, 4) AS BIGINT)) % NULLIF(4, 0)) = 0) AND (((CAST(SUBSTR('2004-08-09', 1, 4) AS BIGINT)) % NULLIF(100, 0)) != 0)) OR (((CAST(SUBSTR('2004-08-09', 1, 4) AS BIGINT)) % NULLIF(400, 0)) = 0)) THEN 29 ELSE 28 END ELSE (CASE WHEN ((CAST(SUBSTR('2004-08-09', 6, 2) AS BIGINT)) - (1)) < 0 THEN NULL ELSE array_extract([31, 0, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31], CAST(((CAST(SUBSTR('2004-08-09', 6, 2) AS BIGINT)) - (1)) + 1 AS BIGINT)) END) END AS n;
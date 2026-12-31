-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  ((CAST(9223372036854775806 AS BIGINT)) + (CAST(1 AS BIGINT))) AS sum,
  ((- CAST(9223372036854775806 AS BIGINT)) - (CAST(1 AS BIGINT))) AS difference,
  ((CAST(1317624576693539401 AS BIGINT)) * (CAST(7 AS BIGINT))) AS product;
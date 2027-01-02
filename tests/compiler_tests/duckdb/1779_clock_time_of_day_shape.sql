-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  LENGTH(SUBSTR(CAST(Now.timestamp AS TEXT), 12, 8)) AS n,
  SUBSTR(SUBSTR(CAST(Now.timestamp AS TEXT), 12, 8), 3, 1) AS a,
  SUBSTR(SUBSTR(CAST(Now.timestamp AS TEXT), 12, 8), 6, 1) AS b
FROM
  (SELECT current_timestamp AT TIME ZONE 'UTC' AS timestamp) AS Now;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      '2026-01-01' AS "from"
   UNION ALL
  
    SELECT
      '2026-02-01' AS "from"
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P."from" AS "from"
FROM
  t_0_P AS P
WHERE
  (P."from" > '2026-01-15');
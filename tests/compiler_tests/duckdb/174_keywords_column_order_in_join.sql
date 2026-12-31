-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_M AS (SELECT * FROM (
  
    SELECT
      1 AS "order"
   UNION ALL
  
    SELECT
      2 AS "order"
  
) AS UNUSED_TABLE_NAME  )
SELECT
  M."order" AS "order",
  'a' AS v
FROM
  t_0_M AS M
WHERE
  (1 = M."order");
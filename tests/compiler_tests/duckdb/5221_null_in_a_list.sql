-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_Value AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      1 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      2 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      ((null) + (1)) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Value.id AS id,
  Value.x AS x,
  CASE WHEN ((CASE WHEN Value.x IS NOT NULL THEN list_contains([2, null], Value.x) END)) THEN 1 ELSE 0 END AS found,
  CASE WHEN NOT ((CASE WHEN Value.x IS NOT NULL THEN list_contains([2, null], Value.x) END)) THEN 1 ELSE 0 END AS missing
FROM
  t_0_Value AS Value ORDER BY id;
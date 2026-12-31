-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS k
   UNION ALL
  
    SELECT
      2 AS k
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  (CASE WHEN CASE WHEN (V.k = 1) THEN [] ELSE ['a', 'b'] END IS NOT NULL AND ',' IS NOT NULL THEN COALESCE(ARRAY_TO_STRING(CASE WHEN (V.k = 1) THEN [] ELSE ['a', 'b'] END, ','), '') END) AS s
FROM
  t_0_V AS V ORDER BY k;
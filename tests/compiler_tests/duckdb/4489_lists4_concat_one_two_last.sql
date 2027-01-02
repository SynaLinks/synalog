-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      [1, 2, 3] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      [] AS l
   UNION ALL
  
    SELECT
      3 AS k,
      [7] AS l
   UNION ALL
  
    SELECT
      4 AS k,
      [5, 5, 9, 1] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  (CASE WHEN ((LEN(ARRAY_CONCAT(t_0_L.l, [1, 2]))) - (1)) < 0 THEN NULL ELSE array_extract(ARRAY_CONCAT(t_0_L.l, [1, 2]), CAST(((LEN(ARRAY_CONCAT(t_0_L.l, [1, 2]))) - (1)) + 1 AS BIGINT)) END) AS v
FROM
  t_1_L AS t_0_L ORDER BY k;
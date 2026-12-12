-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      2 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      null AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2.5E0 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      4 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2.5E0 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      7 AS x
   UNION ALL
  
    SELECT
      'd' AS g,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  list_sort(list_transform(map_entries(histogram(V.x)), lambda synalog_e: {'n': -CAST(synalog_e.value AS BIGINT), 'v': synalog_e.key}))[1].v AS m
FROM
  t_0_V AS V
GROUP BY V.g;
-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_W AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      'pear' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'fig' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'pear' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'fig' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'kiwi' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      null AS w
   UNION ALL
  
    SELECT
      'b' AS g,
      'kiwi' AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_W.g AS g,
  list_sort(list_transform(map_entries(histogram(t_0_W.w)), lambda synalog_e: {'n': -CAST(synalog_e.value AS BIGINT), 'v': synalog_e.key}))[1].v AS m
FROM
  t_1_W AS t_0_W
GROUP BY t_0_W.g;
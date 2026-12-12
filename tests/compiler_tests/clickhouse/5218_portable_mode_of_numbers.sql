-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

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
      2.5 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      4 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2.5 AS x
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
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE arraySort(groupArray(V.x))[indexOf(arrayEnumerateUniq(arraySort(groupArray(V.x))), arrayMax(arrayEnumerateUniq(arraySort(groupArray(V.x)))))] END) AS m
FROM
  t_0_V AS V
GROUP BY 1;
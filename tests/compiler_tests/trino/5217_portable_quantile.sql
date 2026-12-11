-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

WITH t_5_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      10 AS x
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
      'b' AS g,
      4 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      5 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      null AS x
   UNION ALL
  
    SELECT
      'd' AS g,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 0) AS INTEGER) + 1) AS DOUBLE) + ((COUNT(V.x) - 1) * 0 - FLOOR((COUNT(V.x) - 1) * 0)) * (CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(CEIL((COUNT(V.x) - 1) * 0) AS INTEGER) + 1) AS DOUBLE) - CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 0) AS INTEGER) + 1) AS DOUBLE)) END) AS low,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 0.25E0) AS INTEGER) + 1) AS DOUBLE) + ((COUNT(V.x) - 1) * 0.25E0 - FLOOR((COUNT(V.x) - 1) * 0.25E0)) * (CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(CEIL((COUNT(V.x) - 1) * 0.25E0) AS INTEGER) + 1) AS DOUBLE) - CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 0.25E0) AS INTEGER) + 1) AS DOUBLE)) END) AS p25,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 0.5E0) AS INTEGER) + 1) AS DOUBLE) + ((COUNT(V.x) - 1) * 0.5E0 - FLOOR((COUNT(V.x) - 1) * 0.5E0)) * (CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(CEIL((COUNT(V.x) - 1) * 0.5E0) AS INTEGER) + 1) AS DOUBLE) - CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 0.5E0) AS INTEGER) + 1) AS DOUBLE)) END) AS half,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE (element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST((COUNT(V.x) + 1) / 2 AS INTEGER)) + element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(COUNT(V.x) / 2 + 1 AS INTEGER))) / 2.0 END) AS median,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 0.9E0) AS INTEGER) + 1) AS DOUBLE) + ((COUNT(V.x) - 1) * 0.9E0 - FLOOR((COUNT(V.x) - 1) * 0.9E0)) * (CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(CEIL((COUNT(V.x) - 1) * 0.9E0) AS INTEGER) + 1) AS DOUBLE) - CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 0.9E0) AS INTEGER) + 1) AS DOUBLE)) END) AS p90,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 1) AS INTEGER) + 1) AS DOUBLE) + ((COUNT(V.x) - 1) * 1 - FLOOR((COUNT(V.x) - 1) * 1)) * (CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(CEIL((COUNT(V.x) - 1) * 1) AS INTEGER) + 1) AS DOUBLE) - CAST(element_at(array_sort(filter(array_agg(V.x), v -> v IS NOT NULL)), CAST(FLOOR((COUNT(V.x) - 1) * 1) AS INTEGER) + 1) AS DOUBLE)) END) AS high
FROM
  t_5_V AS V
GROUP BY 1;
-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      "a" AS g,
      3 AS x
   UNION ALL
  
    SELECT
      "a" AS g,
      1 AS x
   UNION ALL
  
    SELECT
      "a" AS g,
      3 AS x
   UNION ALL
  
    SELECT
      "a" AS g,
      1 AS x
   UNION ALL
  
    SELECT
      "a" AS g,
      2 AS x
   UNION ALL
  
    SELECT
      "a" AS g,
      null AS x
   UNION ALL
  
    SELECT
      "b" AS g,
      2.5 AS x
   UNION ALL
  
    SELECT
      "b" AS g,
      4 AS x
   UNION ALL
  
    SELECT
      "b" AS g,
      2.5 AS x
   UNION ALL
  
    SELECT
      "c" AS g,
      7 AS x
   UNION ALL
  
    SELECT
      "d" AS g,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  (SELECT synalog_m FROM UNNEST(ARRAY_AGG(V.x IGNORE NULLS)) AS synalog_m GROUP BY synalog_m ORDER BY COUNT(*) DESC, synalog_m LIMIT 1) AS m
FROM
  t_0_V AS V
GROUP BY g;
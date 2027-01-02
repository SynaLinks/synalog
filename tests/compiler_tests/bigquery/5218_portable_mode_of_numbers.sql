-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_mode(l ANY TYPE) AS ((SELECT x FROM UNNEST(l) AS x GROUP BY x ORDER BY COUNT(*) DESC, x = x DESC, x LIMIT 1));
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
      CAST(null AS INT64) AS x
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
      CAST(null AS INT64) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  synalog_mode(ARRAY_AGG(V.x IGNORE NULLS)) AS m
FROM
  t_0_V AS V
GROUP BY g;
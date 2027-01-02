-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      STRUCT("a" AS name, 1.5 AS score, ARRAY["x"] AS tags) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      IF(STRUCT("b" AS name, CAST(null AS INT64) AS score, CAST(ARRAY[] AS ARRAY<STRING>) AS tags) IS NULL, NULL, STRUCT<name STRING, score FLOAT64, tags ARRAY<STRING>>(CAST(STRUCT("b" AS name, CAST(null AS INT64) AS score, CAST(ARRAY[] AS ARRAY<STRING>) AS tags).name AS STRING), CAST(STRUCT("b" AS name, CAST(null AS INT64) AS score, CAST(ARRAY[] AS ARRAY<STRING>) AS tags).score AS FLOAT64), IF(STRUCT("b" AS name, CAST(null AS INT64) AS score, CAST(ARRAY[] AS ARRAY<STRING>) AS tags).tags IS NULL, NULL, ARRAY(SELECT CAST(synalog_e0 AS STRING) FROM UNNEST(STRUCT("b" AS name, CAST(null AS INT64) AS score, CAST(ARRAY[] AS ARRAY<STRING>) AS tags).tags) AS synalog_e0 WITH OFFSET AS synalog_o ORDER BY synalog_o)))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS id,
  P.r.name AS name,
  ARRAY_LENGTH(P.r.tags) AS n,
  P.r.score AS s
FROM
  t_0_P AS P ORDER BY id NULLS LAST;
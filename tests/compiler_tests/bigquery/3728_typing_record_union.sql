-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      STRUCT(2.0 AS m, ARRAY[1, 2] AS xs) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      IF(STRUCT(CAST(null AS INT64) AS m, CAST(ARRAY[] AS ARRAY<INT64>) AS xs) IS NULL, NULL, STRUCT<m FLOAT64, xs ARRAY<INT64>>(CAST(STRUCT(CAST(null AS INT64) AS m, CAST(ARRAY[] AS ARRAY<INT64>) AS xs).m AS FLOAT64), IF(STRUCT(CAST(null AS INT64) AS m, CAST(ARRAY[] AS ARRAY<INT64>) AS xs).xs IS NULL, NULL, ARRAY(SELECT CAST(synalog_e0 AS INT64) FROM UNNEST(STRUCT(CAST(null AS INT64) AS m, CAST(ARRAY[] AS ARRAY<INT64>) AS xs).xs) AS synalog_e0 WITH OFFSET AS synalog_o ORDER BY synalog_o)))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.id AS id,
  ARRAY_LENGTH(t_0_R.r.xs) AS n,
  t_0_R.r.m AS m
FROM
  t_1_R AS t_0_R ORDER BY id NULLS LAST;
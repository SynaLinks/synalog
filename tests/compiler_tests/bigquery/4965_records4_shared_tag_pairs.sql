-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      STRUCT(31 AS age, STRUCT("paris" AS city) AS home, "ann" AS name, ARRAY["a", "b"] AS tags) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      STRUCT(CAST(null AS INT64) AS age, STRUCT("oslo" AS city) AS home, "bob" AS name, CAST(ARRAY[] AS ARRAY<STRING>) AS tags) AS r
   UNION ALL
  
    SELECT
      3 AS id,
      STRUCT(45 AS age, STRUCT("paris" AS city) AS home, "cid" AS name, ARRAY["c"] AS tags) AS r
   UNION ALL
  
    SELECT
      4 AS id,
      STRUCT(22 AS age, STRUCT(CAST(null AS STRING) AS city) AS home, "dee" AS name, ARRAY["a"] AS tags) AS r
   UNION ALL
  
    SELECT
      5 AS id,
      STRUCT(38 AS age, STRUCT("rome" AS city) AS home, "eve" AS name, ARRAY["b", "c", "d"] AS tags) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS a,
  t_0_P.id AS b
FROM
  t_1_P AS P, t_1_P AS t_0_P, UNNEST(P.r.tags) as x_6, UNNEST(t_0_P.r.tags) as x_7
WHERE
  (P.id < t_0_P.id) AND
  (x_6 = x_7)
GROUP BY a, b ORDER BY a NULLS LAST, b NULLS LAST;
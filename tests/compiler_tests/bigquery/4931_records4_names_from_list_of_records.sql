-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_P AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT
  P.r.home.city AS city,
  ARRAY_AGG(STRUCT(P.r.name AS n)) AS l
FROM
  t_2_P AS P
WHERE
  (P.r.home.city IS NOT null)
GROUP BY city)
SELECT
  t_0_L.city AS city,
  x_3.n AS n
FROM
  t_1_L AS t_0_L, UNNEST(t_0_L.l) as x_3 ORDER BY city NULLS LAST, n NULLS LAST;
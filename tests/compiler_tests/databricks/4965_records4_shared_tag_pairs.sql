-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      STRUCT(31 AS age, STRUCT("paris" AS city) AS home, "ann" AS name, ARRAY("a", "b") AS tags) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      STRUCT(null AS age, STRUCT("oslo" AS city) AS home, "bob" AS name, ARRAY() AS tags) AS r
   UNION ALL
  
    SELECT
      3 AS id,
      STRUCT(45 AS age, STRUCT("paris" AS city) AS home, "cid" AS name, ARRAY("c") AS tags) AS r
   UNION ALL
  
    SELECT
      4 AS id,
      STRUCT(22 AS age, STRUCT(null AS city) AS home, "dee" AS name, ARRAY("a") AS tags) AS r
   UNION ALL
  
    SELECT
      5 AS id,
      STRUCT(38 AS age, STRUCT("rome" AS city) AS home, "eve" AS name, ARRAY("b", "c", "d") AS tags) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS a,
  t_0_P.id AS b
FROM
  t_1_P AS P, t_1_P AS t_0_P, LATERAL (SELECT explode(P.r.tags) AS x_6) AS pushkin, LATERAL (SELECT explode(t_0_P.r.tags) AS x_7) AS pushkin
WHERE
  (P.id < t_0_P.id) AND
  (x_6 = x_7)
GROUP BY 1, 2 ORDER BY a NULLS LAST, b NULLS LAST;
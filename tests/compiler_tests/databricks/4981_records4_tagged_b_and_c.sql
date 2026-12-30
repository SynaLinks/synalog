-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_P AS (SELECT * FROM (
  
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
  P.id AS id
FROM
  t_0_P AS P, LATERAL (SELECT explode(P.r.tags) AS x_3) AS pushkin, LATERAL (SELECT explode(P.r.tags) AS x_4) AS pushkin
WHERE
  ("b" = x_3) AND
  ("c" = x_4) ORDER BY id NULLS LAST;
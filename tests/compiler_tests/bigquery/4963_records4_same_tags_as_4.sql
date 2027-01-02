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
  t_0_P.id AS id
FROM
  t_1_P AS P, t_1_P AS t_0_P
WHERE
  (t_0_P.id != 4) AND
  (P.id = 4) AND
  (IF(t_0_P.r.tags IS NULL, NULL, TO_JSON_STRING(t_0_P.r.tags)) = IF(P.r.tags IS NULL, NULL, TO_JSON_STRING(P.r.tags))) ORDER BY id NULLS LAST;
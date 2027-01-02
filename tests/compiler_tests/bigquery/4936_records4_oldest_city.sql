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
  ARRAY_AGG(P.r.home.city order by P.r.age != P.r.age desc, [P.r.age][offset(0)] desc, P.r.home.city != P.r.home.city desc, [P.r.home.city][offset(0)] desc limit 1)[OFFSET(0)] AS c
FROM
  t_1_P AS P
WHERE
  (P.r.age IS NOT null);
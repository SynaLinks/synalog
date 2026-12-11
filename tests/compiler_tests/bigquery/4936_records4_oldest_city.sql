WITH t_1_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      STRUCT("ann" AS name, STRUCT("paris" AS city) AS home, 31 AS age, ARRAY["a", "b"] AS tags) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      STRUCT("bob" AS name, STRUCT("oslo" AS city) AS home, null AS age, ARRAY[] AS tags) AS r
   UNION ALL
  
    SELECT
      3 AS id,
      STRUCT("cid" AS name, STRUCT("paris" AS city) AS home, 45 AS age, ARRAY["c"] AS tags) AS r
   UNION ALL
  
    SELECT
      4 AS id,
      STRUCT("dee" AS name, STRUCT(null AS city) AS home, 22 AS age, ARRAY["a"] AS tags) AS r
   UNION ALL
  
    SELECT
      5 AS id,
      STRUCT("eve" AS name, STRUCT("rome" AS city) AS home, 38 AS age, ARRAY["b", "c", "d"] AS tags) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ARRAY_AGG(P.r.home.city order by  [P.r.age][offset(0)] desc, TO_JSON_STRING(P.r.home.city) desc limit 1)[OFFSET(0)] AS c
FROM
  t_1_P AS P
WHERE
  (P.r.age IS NOT null);
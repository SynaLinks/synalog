-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      JSON_OBJECT('age', 31, 'home', JSON(JSON_OBJECT('city', 'paris')), 'name', 'ann', 'tags', JSON(JSON_ARRAY('a', 'b'))) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      JSON_OBJECT('age', null, 'home', JSON(JSON_OBJECT('city', 'oslo')), 'name', 'bob', 'tags', JSON(JSON_ARRAY())) AS r
   UNION ALL
  
    SELECT
      3 AS id,
      JSON_OBJECT('age', 45, 'home', JSON(JSON_OBJECT('city', 'paris')), 'name', 'cid', 'tags', JSON(JSON_ARRAY('c'))) AS r
   UNION ALL
  
    SELECT
      4 AS id,
      JSON_OBJECT('age', 22, 'home', JSON(JSON_OBJECT('city', null)), 'name', 'dee', 'tags', JSON(JSON_ARRAY('a'))) AS r
   UNION ALL
  
    SELECT
      5 AS id,
      JSON_OBJECT('age', 38, 'home', JSON(JSON_OBJECT('city', 'rome')), 'name', 'eve', 'tags', JSON(JSON_ARRAY('b', 'c', 'd'))) AS r
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT
  JSON_EXTRACT(JSON_EXTRACT(P.r, "$.home"), "$.city") AS city,
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE JSON_GROUP_ARRAY(JSON(JSON_OBJECT('n', JSON_EXTRACT(P.r, "$.name")))) END) AS l
FROM
  t_2_P AS P
WHERE
  (JSON_EXTRACT(JSON_EXTRACT(P.r, "$.home"), "$.city") IS NOT null)
GROUP BY JSON_EXTRACT(JSON_EXTRACT(P.r, "$.home"), "$.city"))
SELECT
  t_0_L.city AS city,
  JSON_EXTRACT(x_3.value, "$.n") AS n
FROM
  t_1_L AS t_0_L, JSON_EACH(t_0_L.l) as x_3 ORDER BY city NULLS LAST, n NULLS LAST;
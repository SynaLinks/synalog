-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_P AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS a,
  t_0_P.id AS b
FROM
  t_1_P AS P, t_1_P AS t_0_P, JSON_EACH(JSON_EXTRACT(P.r, "$.tags")) as x_6, JSON_EACH(JSON_EXTRACT(t_0_P.r, "$.tags")) as x_7
WHERE
  (P.id < t_0_P.id) AND
  (x_6.value = x_7.value)
GROUP BY P.id, t_0_P.id ORDER BY a NULLS LAST, b NULLS LAST;
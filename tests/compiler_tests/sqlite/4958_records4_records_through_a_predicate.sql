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
  P.id AS id,
  UPPER(JSON_EXTRACT(P.r, "$.name")) AS u,
  JSON_ARRAY_LENGTH(JSON_EXTRACT(P.r, "$.tags")) AS n
FROM
  t_1_P AS P ORDER BY id NULLS LAST;
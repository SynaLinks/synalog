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
  t_0_P.id AS id
FROM
  t_1_P AS P, t_1_P AS t_0_P
WHERE
  (t_0_P.id != 1) AND
  (P.id = 1) AND
  (JSON_EXTRACT(t_0_P.r, "$.tags") COLLATE SYNALOG_JSON = JSON_EXTRACT(P.r, "$.tags")) ORDER BY id NULLS LAST;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      JSON_OBJECT('name', 'a', 'score', 1.5, 'tags', JSON(JSON_ARRAY('x'))) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      JSON_OBJECT('name', 'b', 'score', null, 'tags', JSON(JSON_ARRAY())) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS id,
  JSON_EXTRACT(P.r, "$.name") AS name,
  JSON_ARRAY_LENGTH(JSON_EXTRACT(P.r, "$.tags")) AS n,
  JSON_EXTRACT(P.r, "$.score") AS s
FROM
  t_0_P AS P ORDER BY id NULLS LAST;
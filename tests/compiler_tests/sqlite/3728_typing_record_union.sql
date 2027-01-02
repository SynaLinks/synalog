-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      JSON_OBJECT('m', 2.0, 'xs', JSON(JSON_ARRAY(1, 2))) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      JSON_OBJECT('m', null, 'xs', JSON(JSON_ARRAY())) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.id AS id,
  JSON_ARRAY_LENGTH(JSON_EXTRACT(t_0_R.r, "$.xs")) AS n,
  JSON_EXTRACT(t_0_R.r, "$.m") AS m
FROM
  t_1_R AS t_0_R ORDER BY id NULLS LAST;
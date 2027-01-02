-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      JSON_OBJECT('l', JSON(JSON_ARRAY()), 'n', 'a') AS r
   UNION ALL
  
    SELECT
      2 AS k,
      JSON_OBJECT('l', JSON(JSON_ARRAY(7, 8)), 'n', 'b') AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.k AS k,
  JSON_EXTRACT(t_0_R.r, "$.n") AS n,
  JSON_ARRAY_LENGTH(JSON_EXTRACT(t_0_R.r, "$.l")) AS c
FROM
  t_1_R AS t_0_R ORDER BY k NULLS LAST;
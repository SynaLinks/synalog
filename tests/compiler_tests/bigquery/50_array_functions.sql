-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Lists AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      ARRAY[1, 2] AS a,
      ARRAY[3, 4] AS b
   UNION ALL
  
    SELECT
      2 AS id,
      ARRAY[5] AS a,
      ARRAY[6, 7, 8] AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Concatenated AS (SELECT
  Lists.id AS id,
  ARRAY_LENGTH(ARRAY_CONCAT(Lists.a, Lists.b)) AS total_size,
  (CASE WHEN 0 < 0 THEN NULL ELSE ARRAY_CONCAT(Lists.a, Lists.b)[SAFE_OFFSET(0)] END) AS head
FROM
  t_1_Lists AS Lists)
SELECT
  Concatenated.id AS id,
  Concatenated.total_size AS total_size,
  Concatenated.head AS head
FROM
  t_0_Concatenated AS Concatenated ORDER BY id NULLS LAST;
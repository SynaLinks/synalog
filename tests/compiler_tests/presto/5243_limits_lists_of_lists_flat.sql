-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      ARRAY[ARRAY[1, 2], ARRAY[3]] AS l
   UNION ALL
  
    SELECT
      2 AS i,
      ARRAY[ARRAY[3], ARRAY[1]] AS l
   UNION ALL
  
    SELECT
      3 AS i,
      ARRAY[ARRAY[7]] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.i AS i,
  x_5 AS x
FROM
  t_1_L AS t_0_L, UNNEST(TRANSFORM(t_0_L.l, synalog_e -> ROW(synalog_e))) as pushkin(x_4), UNNEST(TRANSFORM(x_4, synalog_e -> ROW(synalog_e))) as pushkin(x_5) ORDER BY i, x;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      ARRAY[STRUCT(ARRAY[1, 2] AS synalog_l), STRUCT(ARRAY[3] AS synalog_l)] AS l
   UNION ALL
  
    SELECT
      2 AS i,
      ARRAY[STRUCT(ARRAY[3] AS synalog_l), STRUCT(ARRAY[1] AS synalog_l)] AS l
   UNION ALL
  
    SELECT
      3 AS i,
      ARRAY[STRUCT(ARRAY[7] AS synalog_l)] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.i AS i,
  x_5 AS x
FROM
  t_1_L AS t_0_L, UNNEST(t_0_L.l) as x_4, UNNEST(x_4.synalog_l) as x_5 ORDER BY i NULLS LAST, x NULLS LAST;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ARRAY[1, 2, 3] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(ARRAY[] AS array(bigint)) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      ARRAY[7] AS l
   UNION ALL
  
    SELECT
      4 AS k,
      ARRAY[5, 5, 9, 1] AS l
   UNION ALL
  
    SELECT
      5 AS k,
      CAST(null AS array(bigint)) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  ELEMENT_AT(TRANSFORM(ARRAY[FILTER(FLATTEN(TRANSFORM(COALESCE(t_0_L.l, ARRAY[]), synalog_u0 -> TRANSFORM(FILTER(COALESCE(ARRAY[3, 6], ARRAY[]), synalog_u1 -> (((synalog_u0) + (synalog_u1)) > 8)), synalog_u1 -> 1))), synalog_v -> synalog_v IS NOT NULL)], synalog_a -> IF(CARDINALITY(synalog_a) = 0, NULL, ARRAY_SUM(synalog_a))), 1) AS v
FROM
  t_1_L AS t_0_L ORDER BY k;
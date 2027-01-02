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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  (CASE WHEN ((CARDINALITY(t_0_L.l || ARRAY[1, 2])) - (1)) < 0 THEN NULL ELSE ELEMENT_AT(t_0_L.l || ARRAY[1, 2], ((CARDINALITY(t_0_L.l || ARRAY[1, 2])) - (1)) + 1) END) AS v
FROM
  t_1_L AS t_0_L ORDER BY k;
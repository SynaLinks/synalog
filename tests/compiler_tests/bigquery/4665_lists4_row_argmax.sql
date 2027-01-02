-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ARRAY[1, 2, 3] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(ARRAY[] AS ARRAY<INT64>) AS l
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
      CAST(null AS ARRAY<INT64>) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  (SELECT
  ARRAY_AGG(x_6 order by (CASE WHEN x_6 < 0 THEN NULL ELSE t_0_L.l[SAFE_OFFSET(x_6)] END) != (CASE WHEN x_6 < 0 THEN NULL ELSE t_0_L.l[SAFE_OFFSET(x_6)] END) desc, [(CASE WHEN x_6 < 0 THEN NULL ELSE t_0_L.l[SAFE_OFFSET(x_6)] END)][offset(0)] desc, x_6 != x_6 desc, [x_6][offset(0)] desc limit 1)[OFFSET(0)] AS synalog_value
FROM
  UNNEST(GENERATE_ARRAY(0, ARRAY_LENGTH(t_0_L.l) - 1)) as x_6) AS v
FROM
  t_2_L AS t_0_L ORDER BY k NULLS LAST;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT * EXCEPT(synalog_row) REPLACE(IF(v IS NULL, NULL, STRUCT(v AS synalog_l)) AS v) FROM (
SELECT *, ROW_NUMBER() OVER (ORDER BY k NULLS LAST) AS synalog_row FROM (
WITH t_3_L AS (SELECT * FROM (
  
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
  ARRAY_AGG(x_6 order by - x_6 = - x_6 desc, [- x_6][offset(0)]) AS synalog_value
FROM
  UNNEST(t_0_L.l) as x_6) AS v
FROM
  t_3_L AS t_0_L ORDER BY k NULLS LAST
) AS _numbered
) AS synalog_rows
ORDER BY synalog_row;
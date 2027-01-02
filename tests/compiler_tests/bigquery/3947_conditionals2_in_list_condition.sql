-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      5 AS x,
      "a" AS s
   UNION ALL
  
    SELECT
      2 AS k,
      -3 AS x,
      CAST(null AS STRING) AS s
   UNION ALL
  
    SELECT
      3 AS k,
      0 AS x,
      "c" AS s
   UNION ALL
  
    SELECT
      4 AS k,
      CAST(null AS INT64) AS x,
      "d" AS s
   UNION ALL
  
    SELECT
      5 AS k,
      12 AS x,
      CAST(null AS STRING) AS s
   UNION ALL
  
    SELECT
      6 AS k,
      7 AS x,
      "f" AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.k AS k,
  CASE WHEN ((CASE WHEN t_0_V.x IS NOT NULL AND ARRAY[0, 5, 7] IS NOT NULL THEN EXISTS(SELECT 1 FROM UNNEST(ARRAY[0, 5, 7]) AS synalog_m WHERE synalog_m = t_0_V.x) END)) THEN "listed" ELSE "other" END AS v
FROM
  t_1_V AS t_0_V ORDER BY k NULLS LAST;
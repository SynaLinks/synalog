-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS g,
      "pos" AS name
   UNION ALL
  
    SELECT
      -1 AS g,
      "neg" AS name
   UNION ALL
  
    SELECT
      0 AS g,
      "zero" AS name
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  L.name AS name
FROM
  t_0_V AS V, t_1_L AS L
WHERE
  (V.x IS NOT null) AND
  (L.g = CASE WHEN (V.x > 0) THEN 1 WHEN (V.x < 0) THEN -1 ELSE 0 END) ORDER BY k NULLS LAST;
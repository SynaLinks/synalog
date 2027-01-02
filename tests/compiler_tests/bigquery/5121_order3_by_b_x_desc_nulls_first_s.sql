-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_R AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      5 AS x,
      "b" AS s,
      true AS b
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(null AS INT64) AS x,
      "a" AS s,
      false AS b
   UNION ALL
  
    SELECT
      3 AS k,
      2 AS x,
      CAST(null AS STRING) AS s,
      true AS b
   UNION ALL
  
    SELECT
      4 AS k,
      5 AS x,
      "c" AS s,
      CAST(null AS BOOL) AS b
   UNION ALL
  
    SELECT
      5 AS k,
      -1 AS x,
      "B" AS s,
      false AS b
   UNION ALL
  
    SELECT
      6 AS k,
      2 AS x,
      "a" AS s,
      true AS b
   UNION ALL
  
    SELECT
      7 AS k,
      CAST(null AS INT64) AS x,
      CAST(null AS STRING) AS s,
      false AS b
   UNION ALL
  
    SELECT
      8 AS k,
      9 AS x,
      "aa" AS s,
      true AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  R.k AS k,
  R.b AS b,
  R.x AS x,
  R.s AS s
FROM
  t_0_R AS R ORDER BY b NULLS LAST, x desc nulls first, s NULLS LAST, k NULLS LAST;
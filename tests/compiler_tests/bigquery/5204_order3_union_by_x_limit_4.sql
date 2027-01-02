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
SELECT * FROM (
  
    SELECT
      R.k AS k,
      R.x AS x
    FROM
      t_0_R AS R
    WHERE
      (R.b = true)
   UNION ALL
  
    SELECT
      ((R.k) + (10)) AS k,
      R.x AS x
    FROM
      t_0_R AS R
    WHERE
      (R.b = false)
  
) AS UNUSED_TABLE_NAME  ORDER BY x NULLS LAST, k NULLS LAST  LIMIT 4;
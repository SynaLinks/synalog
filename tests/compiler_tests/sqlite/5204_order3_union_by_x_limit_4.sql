-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_R AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      5 AS x,
      'b' AS s,
      true AS b
   UNION ALL
  
    SELECT
      2 AS k,
      null AS x,
      'a' AS s,
      false AS b
   UNION ALL
  
    SELECT
      3 AS k,
      2 AS x,
      null AS s,
      true AS b
   UNION ALL
  
    SELECT
      4 AS k,
      5 AS x,
      'c' AS s,
      null AS b
   UNION ALL
  
    SELECT
      5 AS k,
      -1 AS x,
      'B' AS s,
      false AS b
   UNION ALL
  
    SELECT
      6 AS k,
      2 AS x,
      'a' AS s,
      true AS b
   UNION ALL
  
    SELECT
      7 AS k,
      null AS x,
      null AS s,
      false AS b
   UNION ALL
  
    SELECT
      8 AS k,
      9 AS x,
      'aa' AS s,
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
      (CASE WHEN TYPEOF((R.k) + (10)) = 'real' AND TYPEOF(R.k) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (R.k) + (10) END) AS k,
      R.x AS x
    FROM
      t_0_R AS R
    WHERE
      (R.b = false)
  
) AS UNUSED_TABLE_NAME  ORDER BY x NULLS LAST, k NULLS LAST  LIMIT 4;
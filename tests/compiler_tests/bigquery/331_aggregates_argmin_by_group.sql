-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      "x" AS g,
      "a" AS n,
      1 AS s
   UNION ALL
  
    SELECT
      "x" AS g,
      "b" AS n,
      2 AS s
   UNION ALL
  
    SELECT
      "y" AS g,
      "c" AS n,
      9 AS s
   UNION ALL
  
    SELECT
      "y" AS g,
      "d" AS n,
      4 AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  ARRAY_AGG(V.n order by V.s = V.s desc, [V.s][offset(0)], V.n = V.n desc, [V.n][offset(0)] limit 1)[OFFSET(0)] AS w
FROM
  t_1_V AS V
GROUP BY g ORDER BY g NULLS LAST;
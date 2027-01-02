-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      0.0 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      -0.0 AS x
   UNION ALL
  
    SELECT
      3 AS i,
      (CAST(0.0 AS REAL) * (-1)) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F.i AS i
FROM
  t_0_F AS F
WHERE
  (F.x = 0) ORDER BY i NULLS LAST;
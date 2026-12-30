-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      null AS x
   UNION ALL
  
    SELECT
      2 AS k,
      4 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  ((CASE WHEN TYPEOF((V.x) + (1)) = 'real' AND TYPEOF(V.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (V.x) + (1) END) IS NULL) AS n
FROM
  t_0_V AS V ORDER BY k NULLS LAST;
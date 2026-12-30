-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_W AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      2 AS x
   UNION ALL
  
    SELECT
      2 AS k,
      3 AS x
   UNION ALL
  
    SELECT
      3 AS k,
      3 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W.k AS k,
  CASE WHEN (W.k = 3) THEN (CASE WHEN TYPEOF((W.x) * (2)) = 'real' AND TYPEOF(W.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (W.x) * (2) END) ELSE (CASE WHEN TYPEOF((W.x) * (W.x)) = 'real' AND TYPEOF(W.x) = 'integer' AND TYPEOF(W.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (W.x) * (W.x) END) END AS v
FROM
  t_0_W AS W ORDER BY k NULLS LAST;
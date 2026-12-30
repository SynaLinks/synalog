-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS k
   UNION ALL
  
    SELECT
      2 AS k
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.k AS k,
  CASE WHEN (t_0_V.k = 1) THEN null ELSE (CASE WHEN TYPEOF((t_0_V.k) * (2)) = 'real' AND TYPEOF(t_0_V.k) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_V.k) * (2) END) END AS v
FROM
  t_1_V AS t_0_V ORDER BY k NULLS LAST;
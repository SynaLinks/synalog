-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      null AS x
   UNION ALL
  
    SELECT
      2 AS k,
      2 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.k AS k,
  COALESCE((CASE WHEN TYPEOF((t_0_V.x) * (t_0_V.x)) = 'real' AND TYPEOF(t_0_V.x) = 'integer' AND TYPEOF(t_0_V.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_V.x) * (t_0_V.x) END), -1) AS v
FROM
  t_1_V AS t_0_V ORDER BY k NULLS LAST;
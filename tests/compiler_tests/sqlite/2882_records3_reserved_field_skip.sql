-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_V AS (SELECT * FROM (
  
    SELECT
      1 AS k
   UNION ALL
  
    SELECT
      2 AS k
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_1_V.k AS k,
  (CASE WHEN TYPEOF((t_1_V.k) * (3)) = 'real' AND TYPEOF(t_1_V.k) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_V.k) * (3) END) AS v
FROM
  t_2_V AS t_1_V ORDER BY k NULLS LAST;
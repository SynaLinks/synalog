-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_N AS (SELECT * FROM (
  
    SELECT
      1 AS n
   UNION ALL
  
    SELECT
      2 AS n
   UNION ALL
  
    SELECT
      3 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM(1) AS k
FROM
  t_3_N AS t_0_N, t_3_N AS t_1_N, t_3_N AS t_2_N
WHERE
  ((CASE WHEN TYPEOF((t_0_N.n) + (t_1_N.n)) = 'real' AND TYPEOF(t_0_N.n) = 'integer' AND TYPEOF(t_1_N.n) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_N.n) + (t_1_N.n) END) = t_2_N.n);
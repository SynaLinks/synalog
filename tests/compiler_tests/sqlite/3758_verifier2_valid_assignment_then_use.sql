-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_N AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      'x' AS s
   UNION ALL
  
    SELECT
      2 AS n,
      'y' AS s
   UNION ALL
  
    SELECT
      3 AS n,
      'z' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_N.n AS n,
  (CASE WHEN TYPEOF((t_0_N.n) * (2)) = 'real' AND TYPEOF(t_0_N.n) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_N.n) * (2) END) AS d
FROM
  t_1_N AS t_0_N
WHERE
  ((CASE WHEN TYPEOF((t_0_N.n) * (2)) = 'real' AND TYPEOF(t_0_N.n) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_N.n) * (2) END) > 2) ORDER BY n NULLS LAST;
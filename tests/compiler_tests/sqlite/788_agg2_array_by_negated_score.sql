-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_V AS (SELECT * FROM (
  
    SELECT
      'a' AS n,
      3 AS s
   UNION ALL
  
    SELECT
      'b' AS n,
      9 AS s
   UNION ALL
  
    SELECT
      'c' AS n,
      1 AS s
   UNION ALL
  
    SELECT
      'd' AS n,
      5 AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ArgMin(V.n, (CASE WHEN TYPEOF(- (V.s)) = 'real' AND TYPEOF(V.s) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - (V.s) END), null) AS l
FROM
  t_2_V AS V;
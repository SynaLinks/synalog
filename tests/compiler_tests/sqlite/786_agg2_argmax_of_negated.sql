-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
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
  (CASE WHEN 0 < 0 THEN NULL ELSE JSON_EXTRACT(ArgMax(V.n, (CASE WHEN TYPEOF(- (V.s)) = 'real' AND TYPEOF(V.s) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - (V.s) END), 1), '$[' || 0 || ']') END) AS w
FROM
  t_1_V AS V;
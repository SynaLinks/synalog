-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_W AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      'Hello' AS s
   UNION ALL
  
    SELECT
      2 AS k,
      ' a ' AS s
   UNION ALL
  
    SELECT
      3 AS k,
      '' AS s
   UNION ALL
  
    SELECT
      4 AS k,
      'aaa' AS s
   UNION ALL
  
    SELECT
      5 AS k,
      null AS s
   UNION ALL
  
    SELECT
      6 AS k,
      'hello world' AS s
   UNION ALL
  
    SELECT
      7 AS k,
      'naïve' AS s
   UNION ALL
  
    SELECT
      8 AS k,
      'lol' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W.k AS k,
  (CASE WHEN TYPEOF((LENGTH(W.s)) - (LENGTH((CASE WHEN '' IS NOT NULL THEN REPLACE(W.s, 'l', '') END)))) = 'real' AND TYPEOF(LENGTH(W.s)) = 'integer' AND TYPEOF(LENGTH((CASE WHEN '' IS NOT NULL THEN REPLACE(W.s, 'l', '') END))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (LENGTH(W.s)) - (LENGTH((CASE WHEN '' IS NOT NULL THEN REPLACE(W.s, 'l', '') END))) END) AS v
FROM
  t_0_W AS W ORDER BY k NULLS LAST;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_L_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS n,
    0 AS d,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  E.b AS n,
  (CASE WHEN TYPEOF((t_2_L_RecursiveCte.d) + (1)) = 'real' AND TYPEOF(t_2_L_RecursiveCte.d) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_L_RecursiveCte.d) + (1) END) AS d,
  (CASE WHEN TYPEOF((t_2_L_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_L_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_L_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_L_RecursiveCte AS t_2_L_RecursiveCte, t_3_E AS E
WHERE
  (t_2_L_RecursiveCte.synalog_step < 10) AND
  (E.a = t_2_L_RecursiveCte.n)),
t_0_L AS (SELECT
  L_RecursiveCte.n AS n,
  L_RecursiveCte.d AS d
FROM
  t_1_L_RecursiveCte AS L_RecursiveCte
GROUP BY L_RecursiveCte.n, L_RecursiveCte.d)
SELECT
  MAX(L.d) AS m
FROM
  t_0_L AS L;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_E AS (SELECT * FROM (
  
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
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_RecursiveCte AS (SELECT * FROM (
  SELECT
    E.a AS a,
    E.b AS b,
    0 AS synalog_step
  FROM
    t_2_E AS E
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_P_RecursiveCte.a AS a,
  t_4_E.b AS b,
  (CASE WHEN TYPEOF((t_3_P_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_P_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_P_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_P_RecursiveCte AS t_3_P_RecursiveCte, t_2_E AS t_4_E
WHERE
  (t_3_P_RecursiveCte.synalog_step < 8) AND
  (t_4_E.a = t_3_P_RecursiveCte.b)),
t_0_P AS (SELECT
  P_RecursiveCte.a AS a,
  P_RecursiveCte.b AS b
FROM
  t_1_P_RecursiveCte AS P_RecursiveCte
GROUP BY P_RecursiveCte.a, P_RecursiveCte.b)
SELECT
  SUM(1) AS n
FROM
  t_0_P AS P;
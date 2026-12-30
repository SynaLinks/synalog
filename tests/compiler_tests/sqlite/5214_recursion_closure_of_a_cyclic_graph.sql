-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      5 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_T_RecursiveCte AS (SELECT * FROM (
  SELECT
    E.a AS a,
    E.b AS b,
    0 AS synalog_step
  FROM
    t_1_E AS E
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_2_T_RecursiveCte.a AS a,
  t_3_E.b AS b,
  (CASE WHEN TYPEOF((t_2_T_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_T_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_T_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_T_RecursiveCte AS t_2_T_RecursiveCte, t_1_E AS t_3_E
WHERE
  (t_2_T_RecursiveCte.synalog_step < 20) AND
  (t_3_E.a = t_2_T_RecursiveCte.b))
SELECT
  T_RecursiveCte.a AS a,
  T_RecursiveCte.b AS b
FROM
  t_0_T_RecursiveCte AS T_RecursiveCte
GROUP BY T_RecursiveCte.a, T_RecursiveCte.b ORDER BY a NULLS LAST, b NULLS LAST;
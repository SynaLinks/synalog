-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_2_P_RecursiveCte AS (SELECT * FROM (
  SELECT
    E.a AS a,
    E.b AS b,
    0 AS synalog_step
  FROM
    t_3_E AS E
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_4_P_RecursiveCte.a AS a,
  t_5_E.b AS b,
  (CASE WHEN TYPEOF((t_4_P_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_4_P_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_4_P_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_2_P_RecursiveCte AS t_4_P_RecursiveCte, t_3_E AS t_5_E
WHERE
  (t_4_P_RecursiveCte.synalog_step < 5) AND
  (t_5_E.a = t_4_P_RecursiveCte.b)),
t_1_P AS (SELECT
  P_RecursiveCte.a AS a,
  P_RecursiveCte.b AS b
FROM
  t_2_P_RecursiveCte AS P_RecursiveCte
GROUP BY P_RecursiveCte.a, P_RecursiveCte.b)
SELECT
  P.a AS a,
  t_0_P.b AS c
FROM
  t_1_P AS P, t_1_P AS t_0_P
WHERE
  (t_0_P.a = P.b);
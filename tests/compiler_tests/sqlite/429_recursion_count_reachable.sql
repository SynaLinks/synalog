-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_E AS (SELECT * FROM (
  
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
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    E.a AS s,
    E.b AS t,
    0 AS synalog_step
  FROM
    t_2_E AS E
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Reach_RecursiveCte.s AS s,
  t_4_E.b AS t,
  (CASE WHEN TYPEOF((t_3_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Reach_RecursiveCte AS t_3_Reach_RecursiveCte, t_2_E AS t_4_E
WHERE
  (t_3_Reach_RecursiveCte.synalog_step < 5) AND
  (t_4_E.a = t_3_Reach_RecursiveCte.t)),
t_0_Reach AS (SELECT
  Reach_RecursiveCte.s AS s,
  Reach_RecursiveCte.t AS t
FROM
  t_1_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.s, Reach_RecursiveCte.t)
SELECT
  Reach.s AS s,
  SUM(1) AS n
FROM
  t_0_Reach AS Reach
GROUP BY Reach.s ORDER BY s NULLS LAST;
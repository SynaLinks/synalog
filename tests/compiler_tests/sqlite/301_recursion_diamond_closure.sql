-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Edge AS (SELECT * FROM (
  
    SELECT
      's' AS a,
      'l' AS b
   UNION ALL
  
    SELECT
      's' AS a,
      'r' AS b
   UNION ALL
  
    SELECT
      'l' AS a,
      't' AS b
   UNION ALL
  
    SELECT
      'r' AS a,
      't' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    Edge.a AS a,
    Edge.b AS b,
    0 AS synalog_step
  FROM
    t_2_Edge AS Edge
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Reach_RecursiveCte.a AS a,
  t_4_Edge.b AS b,
  (CASE WHEN TYPEOF((t_3_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Reach_RecursiveCte AS t_3_Reach_RecursiveCte, t_2_Edge AS t_4_Edge
WHERE
  (t_3_Reach_RecursiveCte.synalog_step < 10) AND
  (t_4_Edge.a = t_3_Reach_RecursiveCte.b)),
t_0_Reach AS (SELECT
  Reach_RecursiveCte.a AS a,
  Reach_RecursiveCte.b AS b
FROM
  t_1_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.a, Reach_RecursiveCte.b)
SELECT
  SUM(1) AS n
FROM
  t_0_Reach AS Reach;
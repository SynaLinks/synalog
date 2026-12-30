-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS x,
      'b' AS y
   UNION ALL
  
    SELECT
      'b' AS x,
      'c' AS y
   UNION ALL
  
    SELECT
      'c' AS x,
      'd' AS y
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    Edge.x AS x,
    Edge.y AS y,
    0 AS synalog_step
  FROM
    t_2_Edge AS Edge
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Reach_RecursiveCte.x AS x,
  t_4_Edge.y AS y,
  (CASE WHEN TYPEOF((t_3_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Reach_RecursiveCte AS t_3_Reach_RecursiveCte, t_2_Edge AS t_4_Edge
WHERE
  (t_3_Reach_RecursiveCte.synalog_step < 10) AND
  (t_4_Edge.x = t_3_Reach_RecursiveCte.y)),
t_0_Reach AS (SELECT
  Reach_RecursiveCte.x AS x,
  Reach_RecursiveCte.y AS y
FROM
  t_1_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.x, Reach_RecursiveCte.y)
SELECT
  SUM(1) AS n
FROM
  t_0_Reach AS Reach;
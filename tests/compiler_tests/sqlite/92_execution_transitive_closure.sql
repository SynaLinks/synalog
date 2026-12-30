-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_Edge AS (SELECT * FROM (
  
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
t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    Edge.x AS x,
    Edge.y AS y,
    0 AS synalog_step
  FROM
    t_1_Edge AS Edge
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_2_Reach_RecursiveCte.x AS x,
  t_3_Edge.y AS y,
  (CASE WHEN TYPEOF((t_2_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_Reach_RecursiveCte AS t_2_Reach_RecursiveCte, t_1_Edge AS t_3_Edge
WHERE
  (t_2_Reach_RecursiveCte.synalog_step < 10) AND
  (t_3_Edge.x = t_2_Reach_RecursiveCte.y))
SELECT
  Reach_RecursiveCte.x AS x,
  Reach_RecursiveCte.y AS y
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.x, Reach_RecursiveCte.y ORDER BY x NULLS LAST, y NULLS LAST;
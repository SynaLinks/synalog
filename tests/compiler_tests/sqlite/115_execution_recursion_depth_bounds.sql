-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS x,
      2 AS y
   UNION ALL
  
    SELECT
      2 AS x,
      3 AS y
   UNION ALL
  
    SELECT
      3 AS x,
      4 AS y
   UNION ALL
  
    SELECT
      4 AS x,
      5 AS y
   UNION ALL
  
    SELECT
      5 AS x,
      6 AS y
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS y,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  Edge.y AS y,
  (CASE WHEN TYPEOF((t_1_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_Reach_RecursiveCte AS t_1_Reach_RecursiveCte, t_2_Edge AS Edge
WHERE
  (t_1_Reach_RecursiveCte.synalog_step < 20) AND
  (Edge.x = t_1_Reach_RecursiveCte.y))
SELECT
  Reach_RecursiveCte.y AS y
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.y ORDER BY y NULLS LAST;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Edge AS (SELECT * FROM (
  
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
   UNION ALL
  
    SELECT
      4 AS a,
      5 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  Edge.b AS x,
  (CASE WHEN TYPEOF((t_1_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_Reach_RecursiveCte AS t_1_Reach_RecursiveCte, t_2_Edge AS Edge
WHERE
  (t_1_Reach_RecursiveCte.synalog_step < 2) AND
  (Edge.a = t_1_Reach_RecursiveCte.x))
SELECT
  Reach_RecursiveCte.x AS x
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.x ORDER BY x NULLS LAST;
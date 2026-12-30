-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS "from",
      'b' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'b' AS "from",
      'c' AS "to",
      true AS ok
   UNION ALL
  
    SELECT
      'c' AS "from",
      'd' AS "to",
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    'a' AS node,
    0 AS hops,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  Edge."to" AS node,
  (CASE WHEN TYPEOF((t_1_Reach_RecursiveCte.hops) + (1)) = 'real' AND TYPEOF(t_1_Reach_RecursiveCte.hops) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_Reach_RecursiveCte.hops) + (1) END) AS hops,
  (CASE WHEN TYPEOF((t_1_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_Reach_RecursiveCte AS t_1_Reach_RecursiveCte, t_2_Edge AS Edge
WHERE
  (t_1_Reach_RecursiveCte.synalog_step < 50) AND
  (Edge."from" = t_1_Reach_RecursiveCte.node) AND
  (Edge.ok = true))
SELECT
  Reach_RecursiveCte.node AS node,
  Reach_RecursiveCte.hops AS hops
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.node, Reach_RecursiveCte.hops ORDER BY node NULLS LAST;
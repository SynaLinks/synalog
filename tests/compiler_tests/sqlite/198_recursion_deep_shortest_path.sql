-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_Edge AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      0 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Hop_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS node,
    0 AS d,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  Edge.b AS node,
  (CASE WHEN TYPEOF((t_2_Hop_RecursiveCte.d) + (1)) = 'real' AND TYPEOF(t_2_Hop_RecursiveCte.d) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Hop_RecursiveCte.d) + (1) END) AS d,
  (CASE WHEN TYPEOF((t_2_Hop_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_Hop_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Hop_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Hop_RecursiveCte AS t_2_Hop_RecursiveCte, t_3_Edge AS Edge
WHERE
  (t_2_Hop_RecursiveCte.d < 5) AND
  (t_2_Hop_RecursiveCte.synalog_step < 25) AND
  (Edge.a = t_2_Hop_RecursiveCte.node)),
t_0_Hop AS (SELECT
  Hop_RecursiveCte.node AS node,
  Hop_RecursiveCte.d AS d
FROM
  t_1_Hop_RecursiveCte AS Hop_RecursiveCte
GROUP BY Hop_RecursiveCte.node, Hop_RecursiveCte.d)
SELECT
  Hop.node AS node,
  MIN(Hop.d) AS d
FROM
  t_0_Hop AS Hop
GROUP BY Hop.node ORDER BY node NULLS LAST;
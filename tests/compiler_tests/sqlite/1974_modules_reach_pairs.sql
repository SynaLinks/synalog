-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Local AS (SELECT * FROM (
  
    SELECT
      'x' AS a,
      'y' AS b
   UNION ALL
  
    SELECT
      'y' AS a,
      'z' AS b
   UNION ALL
  
    SELECT
      'z' AS a,
      'w' AS b
   UNION ALL
  
    SELECT
      'p' AS a,
      'q' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Graph_Reach_RecursiveCte_f1 AS (SELECT * FROM (
  SELECT
    Local.a AS a,
    Local.b AS b,
    0 AS synalog_step
  FROM
    t_2_Local AS Local
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Graph_Reach_RecursiveCte_f1.a AS a,
  t_4_Local.b AS b,
  (CASE WHEN TYPEOF((t_3_Graph_Reach_RecursiveCte_f1.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Graph_Reach_RecursiveCte_f1.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Graph_Reach_RecursiveCte_f1.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Graph_Reach_RecursiveCte_f1 AS t_3_Graph_Reach_RecursiveCte_f1, t_2_Local AS t_4_Local
WHERE
  (t_3_Graph_Reach_RecursiveCte_f1.synalog_step < 8) AND
  (t_4_Local.a = t_3_Graph_Reach_RecursiveCte_f1.b)),
t_0_R AS (SELECT
  Graph_Reach_RecursiveCte_f1.a AS a,
  Graph_Reach_RecursiveCte_f1.b AS b
FROM
  t_1_Graph_Reach_RecursiveCte_f1 AS Graph_Reach_RecursiveCte_f1
GROUP BY Graph_Reach_RecursiveCte_f1.a, Graph_Reach_RecursiveCte_f1.b)
SELECT
  R.a AS a,
  R.b AS b
FROM
  t_0_R AS R ORDER BY a NULLS LAST, b NULLS LAST;
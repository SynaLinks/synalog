-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_4_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_2_Select_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  Edge.b AS x,
  (CASE WHEN TYPEOF((t_3_Select_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Select_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Select_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_2_Select_RecursiveCte AS t_3_Select_RecursiveCte, t_4_Edge AS Edge
WHERE
  (t_3_Select_RecursiveCte.synalog_step < 5) AND
  (Edge.a = t_3_Select_RecursiveCte.x)),
t_1_Select AS (SELECT
  Select_RecursiveCte.x AS x
FROM
  t_2_Select_RecursiveCte AS Select_RecursiveCte
GROUP BY Select_RecursiveCte.x)
SELECT
  SUM(1) AS n
FROM
  t_1_Select AS t_0_Select;
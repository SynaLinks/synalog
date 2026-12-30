-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS "from",
      2 AS "to"
   UNION ALL
  
    SELECT
      2 AS "from",
      3 AS "to"
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    Edge."to" AS "to",
    0 AS synalog_step
  FROM
    t_1_Edge AS Edge
  WHERE
    (Edge."from" = 1)
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Edge."to" AS "to",
  (CASE WHEN TYPEOF((t_2_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_Reach_RecursiveCte AS t_2_Reach_RecursiveCte, t_1_Edge AS t_3_Edge
WHERE
  (t_2_Reach_RecursiveCte.synalog_step < 5) AND
  (t_3_Edge."from" = t_2_Reach_RecursiveCte."to"))
SELECT
  Reach_RecursiveCte."to" AS "to"
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte."to" ORDER BY "to" NULLS LAST;
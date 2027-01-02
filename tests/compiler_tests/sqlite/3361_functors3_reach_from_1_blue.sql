-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_Link AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b,
      'red' AS c
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b,
      'red' AS c
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b,
      'blue' AS c
   UNION ALL
  
    SELECT
      4 AS a,
      5 AS b,
      'red' AS c
   UNION ALL
  
    SELECT
      2 AS a,
      5 AS b,
      'blue' AS c
   UNION ALL
  
    SELECT
      5 AS a,
      6 AS b,
      'blue' AS c
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_RecursiveCte_f1 AS (SELECT * FROM (
  SELECT
    Link.a AS a,
    Link.b AS b,
    0 AS synalog_step
  FROM
    t_3_Link AS Link
  WHERE
    (Link.c = 'blue')
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_4_Reach_RecursiveCte_f1.a AS a,
  t_6_Link.b AS b,
  (CASE WHEN TYPEOF((t_4_Reach_RecursiveCte_f1.synalog_step) + (1)) = 'real' AND TYPEOF(t_4_Reach_RecursiveCte_f1.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_4_Reach_RecursiveCte_f1.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Reach_RecursiveCte_f1 AS t_4_Reach_RecursiveCte_f1, t_3_Link AS t_6_Link
WHERE
  (t_4_Reach_RecursiveCte_f1.synalog_step < 5000) AND
  (t_6_Link.c = 'blue') AND
  (t_4_Reach_RecursiveCte_f1.b = t_6_Link.a)),
t_0_R AS (SELECT
  Reach_RecursiveCte_f1.a AS a,
  Reach_RecursiveCte_f1.b AS b
FROM
  t_1_Reach_RecursiveCte_f1 AS Reach_RecursiveCte_f1
GROUP BY Reach_RecursiveCte_f1.a, Reach_RecursiveCte_f1.b)
SELECT
  R.b AS b
FROM
  t_0_R AS R
WHERE
  (R.a = 1) ORDER BY b NULLS LAST;
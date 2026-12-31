-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_5_Link AS (SELECT * FROM (
  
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
t_3_Reach_RecursiveCte_f1 AS (SELECT * FROM (
  SELECT
    Link.a AS a,
    Link.b AS b,
    0 AS synalog_step
  FROM
    t_5_Link AS Link
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_6_Reach_RecursiveCte_f1.a AS a,
  t_8_Link.b AS b,
  (CASE WHEN TYPEOF((t_6_Reach_RecursiveCte_f1.synalog_step) + (1)) = 'real' AND TYPEOF(t_6_Reach_RecursiveCte_f1.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_6_Reach_RecursiveCte_f1.synalog_step) + (1) END) AS synalog_step
FROM
  t_3_Reach_RecursiveCte_f1 AS t_6_Reach_RecursiveCte_f1, t_5_Link AS t_8_Link
WHERE
  (t_6_Reach_RecursiveCte_f1.synalog_step < 5000) AND
  (t_6_Reach_RecursiveCte_f1.b = t_8_Link.a)),
t_2_R1 AS (SELECT
  Reach_RecursiveCte_f1.a AS a,
  Reach_RecursiveCte_f1.b AS b
FROM
  t_3_Reach_RecursiveCte_f1 AS Reach_RecursiveCte_f1
GROUP BY Reach_RecursiveCte_f1.a, Reach_RecursiveCte_f1.b),
t_1_Reach_RecursiveCte_f2 AS (SELECT * FROM (
  SELECT
    R1.a AS a,
    R1.b AS b,
    0 AS synalog_step
  FROM
    t_2_R1 AS R1
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_9_Reach_RecursiveCte_f2.a AS a,
  t_10_R1.b AS b,
  (CASE WHEN TYPEOF((t_9_Reach_RecursiveCte_f2.synalog_step) + (1)) = 'real' AND TYPEOF(t_9_Reach_RecursiveCte_f2.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_9_Reach_RecursiveCte_f2.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Reach_RecursiveCte_f2 AS t_9_Reach_RecursiveCte_f2, t_2_R1 AS t_10_R1
WHERE
  (t_9_Reach_RecursiveCte_f2.synalog_step < 5000) AND
  (t_10_R1.a = t_9_Reach_RecursiveCte_f2.b)),
t_0_R2 AS (SELECT
  Reach_RecursiveCte_f2.a AS a,
  Reach_RecursiveCte_f2.b AS b
FROM
  t_1_Reach_RecursiveCte_f2 AS Reach_RecursiveCte_f2
GROUP BY Reach_RecursiveCte_f2.a, Reach_RecursiveCte_f2.b)
SELECT
  SUM(1) AS n
FROM
  t_0_R2 AS R2;
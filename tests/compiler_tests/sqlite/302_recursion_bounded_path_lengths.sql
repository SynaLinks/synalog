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
t_1_Path_RecursiveCte AS (SELECT * FROM (
  SELECT
    Edge.a AS a,
    Edge.b AS b,
    1 AS n,
    0 AS synalog_step
  FROM
    t_2_Edge AS Edge
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Path_RecursiveCte.a AS a,
  t_4_Edge.b AS b,
  (CASE WHEN TYPEOF((t_3_Path_RecursiveCte.n) + (1)) = 'real' AND TYPEOF(t_3_Path_RecursiveCte.n) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Path_RecursiveCte.n) + (1) END) AS n,
  (CASE WHEN TYPEOF((t_3_Path_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Path_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Path_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Path_RecursiveCte AS t_3_Path_RecursiveCte, t_2_Edge AS t_4_Edge
WHERE
  (t_3_Path_RecursiveCte.n < 3) AND
  (t_3_Path_RecursiveCte.synalog_step < 30) AND
  (t_4_Edge.a = t_3_Path_RecursiveCte.b)),
t_0_Path AS (SELECT
  Path_RecursiveCte.a AS a,
  Path_RecursiveCte.b AS b,
  Path_RecursiveCte.n AS n
FROM
  t_1_Path_RecursiveCte AS Path_RecursiveCte
GROUP BY Path_RecursiveCte.a, Path_RecursiveCte.b, Path_RecursiveCte.n)
SELECT
  Path.n AS n
FROM
  t_0_Path AS Path
GROUP BY Path.n ORDER BY n NULLS LAST;
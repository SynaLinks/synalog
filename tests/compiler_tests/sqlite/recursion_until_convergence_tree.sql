-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_Child AS (SELECT * FROM (
  
    SELECT
      'root' AS p,
      'a' AS c
   UNION ALL
  
    SELECT
      'a' AS p,
      'b' AS c
   UNION ALL
  
    SELECT
      'b' AS p,
      'c' AS c
   UNION ALL
  
    SELECT
      'a' AS p,
      'd' AS c
  
) AS UNUSED_TABLE_NAME  ),
t_0_Below_RecursiveCte AS (SELECT * FROM (
  SELECT
    Child.c AS n,
    0 AS synalog_step
  FROM
    t_1_Child AS Child
  WHERE
    (Child.p = 'root')
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Child.c AS n,
  (CASE WHEN TYPEOF((t_2_Below_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_Below_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Below_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_Below_RecursiveCte AS t_2_Below_RecursiveCte, t_1_Child AS t_3_Child
WHERE
  (t_2_Below_RecursiveCte.synalog_step < 5000) AND
  (t_3_Child.p = t_2_Below_RecursiveCte.n))
SELECT
  Below_RecursiveCte.n AS n
FROM
  t_0_Below_RecursiveCte AS Below_RecursiveCte
GROUP BY Below_RecursiveCte.n ORDER BY n NULLS LAST;
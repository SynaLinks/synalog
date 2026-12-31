-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      3 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      1 AS a,
      4 AS b,
      5 AS w
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b,
      4 AS w
   UNION ALL
  
    SELECT
      2 AS a,
      5 AS b,
      5 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      1 AS b,
      5 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      2 AS b,
      3 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b,
      4 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      5 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      4 AS a,
      1 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      4 AS a,
      3 AS b,
      3 AS w
   UNION ALL
  
    SELECT
      5 AS a,
      2 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      5 AS a,
      3 AS b,
      5 AS w
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  E.b AS x,
  (CASE WHEN TYPEOF((t_1_R_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_1_R_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_R_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_R_RecursiveCte AS t_1_R_RecursiveCte, t_2_E AS E
WHERE
  (t_1_R_RecursiveCte.synalog_step < 5000) AND
  (E.a = t_1_R_RecursiveCte.x))
SELECT
  R_RecursiveCte.x AS x
FROM
  t_0_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x ORDER BY x NULLS LAST;
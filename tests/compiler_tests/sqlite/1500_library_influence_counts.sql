-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_RecursiveCte AS (SELECT * FROM (
  SELECT
    Influenced.a AS a,
    Influenced.b AS b,
    0 AS synalog_step
  FROM
    t_2_Influenced AS Influenced
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Down_RecursiveCte.a AS a,
  t_4_Influenced.b AS b,
  (CASE WHEN TYPEOF((t_3_Down_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Down_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Down_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Down_RecursiveCte AS t_3_Down_RecursiveCte, t_2_Influenced AS t_4_Influenced
WHERE
  (t_3_Down_RecursiveCte.synalog_step < 6) AND
  (t_4_Influenced.a = t_3_Down_RecursiveCte.b)),
t_0_Down AS (SELECT
  Down_RecursiveCte.a AS a,
  Down_RecursiveCte.b AS b
FROM
  t_1_Down_RecursiveCte AS Down_RecursiveCte
GROUP BY Down_RecursiveCte.a, Down_RecursiveCte.b)
SELECT
  Down.a AS a,
  SUM(1) AS n
FROM
  t_0_Down AS Down
GROUP BY Down.a ORDER BY a NULLS LAST, n NULLS LAST;
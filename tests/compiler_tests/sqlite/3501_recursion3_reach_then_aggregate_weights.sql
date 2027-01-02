-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b,
      1 AS w
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      1 AS b,
      3 AS w
   UNION ALL
  
    SELECT
      4 AS a,
      5 AS b,
      10 AS w
  
) AS UNUSED_TABLE_NAME  ),
t_3_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_5_E.b AS x,
  (CASE WHEN TYPEOF((t_4_R_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_4_R_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_4_R_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_3_R_RecursiveCte AS t_4_R_RecursiveCte, t_1_E AS t_5_E
WHERE
  (t_4_R_RecursiveCte.synalog_step < 5000) AND
  (t_5_E.a = t_4_R_RecursiveCte.x)),
t_2_R AS (SELECT
  R_RecursiveCte.x AS x
FROM
  t_3_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x)
SELECT
  SUM(E.w) AS t
FROM
  t_1_E AS E, t_2_R AS R, t_2_R AS t_0_R
WHERE
  (R.x = E.a) AND
  (t_0_R.x = E.b);
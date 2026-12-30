-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_RecursiveCte AS (SELECT * FROM (
  SELECT
    E.b AS n,
    1 AS l,
    0 AS synalog_step
  FROM
    t_1_E AS E
  WHERE
    (E.a = 1)
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_E.b AS n,
  (CASE WHEN TYPEOF((t_2_P_RecursiveCte.l) + (1)) = 'real' AND TYPEOF(t_2_P_RecursiveCte.l) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_P_RecursiveCte.l) + (1) END) AS l,
  (CASE WHEN TYPEOF((t_2_P_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_P_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_P_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_P_RecursiveCte AS t_2_P_RecursiveCte, t_1_E AS t_3_E
WHERE
  (t_2_P_RecursiveCte.l < 3) AND
  (t_2_P_RecursiveCte.synalog_step < 5) AND
  (t_3_E.a = t_2_P_RecursiveCte.n))
SELECT
  P_RecursiveCte.n AS n,
  P_RecursiveCte.l AS l
FROM
  t_0_P_RecursiveCte AS P_RecursiveCte
GROUP BY P_RecursiveCte.n, P_RecursiveCte.l ORDER BY n NULLS LAST, l NULLS LAST;
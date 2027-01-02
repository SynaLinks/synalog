-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_E AS (SELECT * FROM (
  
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
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_RecursiveCte AS (SELECT * FROM (
  SELECT
    '1' AS p,
    1 AS last,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((((t_2_Path_RecursiveCte.p) || ('-'))) || (SYNALOG_NUMBER_TEXT(E.b))) AS p,
  E.b AS last,
  (CASE WHEN TYPEOF((t_2_Path_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_Path_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Path_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Path_RecursiveCte AS t_2_Path_RecursiveCte, t_3_E AS E
WHERE
  (t_2_Path_RecursiveCte.synalog_step < 10) AND
  (E.a = t_2_Path_RecursiveCte.last)),
t_0_Path AS (SELECT
  Path_RecursiveCte.p AS p,
  Path_RecursiveCte.last AS last
FROM
  t_1_Path_RecursiveCte AS Path_RecursiveCte
GROUP BY Path_RecursiveCte.p, Path_RecursiveCte.last)
SELECT
  Path.last AS n,
  SUM(1) AS c
FROM
  t_0_Path AS Path
GROUP BY Path.last ORDER BY n NULLS LAST;
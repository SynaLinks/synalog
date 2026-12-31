-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_U AS (SELECT * FROM (
  
    SELECT
      'ann' AS u,
      31 AS age
   UNION ALL
  
    SELECT
      'bob' AS u,
      25 AS age
   UNION ALL
  
    SELECT
      'cid' AS u,
      40 AS age
   UNION ALL
  
    SELECT
      'dee' AS u,
      19 AS age
   UNION ALL
  
    SELECT
      'eve' AS u,
      52 AS age
   UNION ALL
  
    SELECT
      'fay' AS u,
      28 AS age
   UNION ALL
  
    SELECT
      'gus' AS u,
      35 AS age
  
) AS UNUSED_TABLE_NAME  ),
t_5_F AS (SELECT * FROM (
  
    SELECT
      'ann' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'cid' AS b
   UNION ALL
  
    SELECT
      'cid' AS a,
      'dee' AS b
   UNION ALL
  
    SELECT
      'dee' AS a,
      'cid' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'fay' AS a,
      'fay' AS b
   UNION ALL
  
    SELECT
      'ann' AS a,
      'cid' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_4_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    F.a AS u,
    F.b AS v,
    0 AS synalog_step
  FROM
    t_5_F AS F
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_6_R_RecursiveCte.u AS u,
  t_7_F.b AS v,
  (CASE WHEN TYPEOF((t_6_R_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_6_R_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_6_R_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_4_R_RecursiveCte AS t_6_R_RecursiveCte, t_5_F AS t_7_F
WHERE
  (t_6_R_RecursiveCte.synalog_step < 5000) AND
  (t_7_F.a = t_6_R_RecursiveCte.v)),
t_3_R AS (SELECT
  R_RecursiveCte.u AS u,
  R_RecursiveCte.v AS v
FROM
  t_4_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.u, R_RecursiveCte.v)
SELECT
  t_0_U.u AS u,
  SUM(1) AS n
FROM
  t_2_U AS t_0_U, t_2_U AS t_1_U
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_6.value)) AS synalog_value
  FROM
    t_3_R AS R, JSON_EACH(JSON_ARRAY(0)) as x_6
  WHERE
    (R.u = t_0_U.u) AND
    (R.v = t_1_U.u)) IS NULL)
GROUP BY t_0_U.u ORDER BY u NULLS LAST;
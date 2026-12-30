-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_RecursiveCte AS (SELECT * FROM (
  SELECT
    t_2_E.boss AS id,
    0 AS synalog_step
  FROM
    t_3_E AS t_2_E
  WHERE
    (t_2_E.id = 7)
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_5_E.boss AS id,
  (CASE WHEN TYPEOF((t_4_Up_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_4_Up_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_4_Up_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Up_RecursiveCte AS t_4_Up_RecursiveCte, t_3_E AS t_5_E
WHERE
  (t_4_Up_RecursiveCte.synalog_step < 10) AND
  (t_5_E.id = t_4_Up_RecursiveCte.id)),
t_0_Up AS (SELECT
  Up_RecursiveCte.id AS id
FROM
  t_1_Up_RecursiveCte AS Up_RecursiveCte
GROUP BY Up_RecursiveCte.id)
SELECT
  E.n AS n
FROM
  t_0_Up AS Up, t_3_E AS E
WHERE
  (E.id = Up.id) ORDER BY n NULLS LAST;
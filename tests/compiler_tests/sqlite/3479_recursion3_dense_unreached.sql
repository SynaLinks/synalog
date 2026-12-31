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
t_1_N_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS x
    FROM
      t_2_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS x
    FROM
      t_2_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_N AS (SELECT
  N_MultBodyAggAux.x AS x
FROM
  t_1_N_MultBodyAggAux AS N_MultBodyAggAux
GROUP BY N_MultBodyAggAux.x),
t_5_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_7_E.b AS x,
  (CASE WHEN TYPEOF((t_6_R_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_6_R_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_6_R_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_5_R_RecursiveCte AS t_6_R_RecursiveCte, t_2_E AS t_7_E
WHERE
  (t_6_R_RecursiveCte.synalog_step < 5000) AND
  (t_7_E.a = t_6_R_RecursiveCte.x)),
t_4_R AS (SELECT
  R_RecursiveCte.x AS x
FROM
  t_5_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x)
SELECT
  N.x AS x
FROM
  t_0_N AS N
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_10.value)) AS synalog_value
  FROM
    t_4_R AS R, JSON_EACH(JSON_ARRAY(0)) as x_10
  WHERE
    (R.x = N.x)) IS NULL) ORDER BY x NULLS LAST;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;
SET SESSION cte_max_recursion_depth = 4294967295;

WITH RECURSIVE t_1_U AS (SELECT * FROM (
  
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
t_4_F AS (SELECT * FROM (
  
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
t_3_R_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        F.b AS v,
        0 AS synalog_step
      FROM
        t_4_F AS F
      WHERE
        (F.a = 'ann')
     UNION ALL
    
      SELECT
        t_5_F.b AS v,
        ((0) + (1)) AS synalog_step
      FROM
        t_4_F AS t_7_F, t_4_F AS t_5_F
      WHERE
        (0 < 5000) AND
        (1 = 0) AND
        (t_7_F.a = 'ann') AND
        (t_5_F.a = t_7_F.b)
     UNION ALL
    
      SELECT
        t_9_F.b AS v,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_4_F AS t_13_F, t_4_F AS t_11_F, t_4_F AS t_9_F
      WHERE
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_9_F.a = t_11_F.b) AND
        (t_13_F.a = 'ann') AND
        (t_11_F.a = t_13_F.b)
     UNION ALL
    
      SELECT
        t_15_F.b AS v,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_4_F AS t_21_F, t_4_F AS t_19_F, t_4_F AS t_17_F, t_4_F AS t_15_F
      WHERE
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_15_F.a = t_17_F.b) AND
        (t_17_F.a = t_19_F.b) AND
        (t_21_F.a = 'ann') AND
        (t_19_F.a = t_21_F.b)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_23_F.b AS v,
  ((t_22_R_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_3_R_RecursiveCte AS t_22_R_RecursiveCte, t_4_F AS t_23_F
WHERE
  (t_22_R_RecursiveCte.synalog_step < 5000) AND
  (t_23_F.a = t_22_R_RecursiveCte.v)),
t_2_R AS (SELECT
  R_RecursiveCte.v AS v
FROM
  t_3_R_RecursiveCte AS R_RecursiveCte
GROUP BY 1)
SELECT * FROM (
SELECT
  t_0_U.u AS v
FROM
  t_1_U AS t_0_U
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    t_2_R AS R
  WHERE
    (R.v = t_0_U.u)) IS NULL)
) AS UNUSED_TABLE_NAME ORDER BY v IS NULL, v;
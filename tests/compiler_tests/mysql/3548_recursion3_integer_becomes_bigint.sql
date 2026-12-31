-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;
SET SESSION cte_max_recursion_depth = 4294967295;

WITH RECURSIVE t_1_S_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        0 AS i,
        1 AS v,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((0) + (1)) AS i,
        ((CAST(1 AS SIGNED)) * (2)) AS v,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((0) + (1))) + (1)) AS i,
        ((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2)) AS v,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((0) + (1)) < 32) AND
        (((0) + (1)) < 5000) AND
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((0) + (1))) + (1))) + (1)) AS i,
        ((CAST(SIGN(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2)) AS v,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((0) + (1))) + (1)) < 32) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 32) AND
        (((0) + (1)) < 5000) AND
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS i,
        ((CAST(SIGN(((CAST(SIGN(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2)) AS v,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((0) + (1))) + (1))) + (1)) < 32) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 32) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 32) AND
        (((0) + (1)) < 5000) AND
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS i,
        ((CAST(SIGN(((CAST(SIGN(((CAST(SIGN(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(SIGN(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(SIGN(((CAST(1 AS SIGNED)) * (2))) * FLOOR(ABS(((CAST(1 AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2))) + 0.5) AS SIGNED)) * (2)) AS v,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 32) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 5000) AND
        (((((((0) + (1))) + (1))) + (1)) < 32) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 32) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 32) AND
        (((0) + (1)) < 5000) AND
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_21_S_RecursiveCte.i) + (1)) AS i,
  ((CAST(SIGN(t_21_S_RecursiveCte.v) * FLOOR(ABS(t_21_S_RecursiveCte.v) + 0.5) AS SIGNED)) * (2)) AS v,
  ((t_21_S_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_1_S_RecursiveCte AS t_21_S_RecursiveCte
WHERE
  (t_21_S_RecursiveCte.i < 32) AND
  (t_21_S_RecursiveCte.synalog_step < 5000)),
t_0_S AS (SELECT
  S_RecursiveCte.i AS i,
  S_RecursiveCte.v AS v
FROM
  t_1_S_RecursiveCte AS S_RecursiveCte
GROUP BY 1, 2)
SELECT
  S.v AS v
FROM
  t_0_S AS S
WHERE
  (S.i = 32);
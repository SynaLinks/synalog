-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;
SET SESSION cte_max_recursion_depth = 4294967295;

WITH RECURSIVE t_0_T_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        1 AS n,
        1 AS t,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((1) + (1)) AS n,
        ((((1) + (1))) + (1)) AS t,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((1) + (1))) + (1)) AS n,
        ((((((((1) + (1))) + (1))) + (((1) + (1))))) + (1)) AS t,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((1) + (1)) < 6) AND
        (((0) + (1)) < 5000) AND
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((1) + (1))) + (1))) + (1)) AS n,
        ((((((((((((1) + (1))) + (1))) + (((1) + (1))))) + (1))) + (((((1) + (1))) + (1))))) + (1)) AS t,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((1) + (1))) + (1)) < 6) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((1) + (1)) < 6) AND
        (((0) + (1)) < 5000) AND
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((1) + (1))) + (1))) + (1))) + (1)) AS n,
        ((((((((((((((((1) + (1))) + (1))) + (((1) + (1))))) + (1))) + (((((1) + (1))) + (1))))) + (1))) + (((((((1) + (1))) + (1))) + (1))))) + (1)) AS t,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((1) + (1))) + (1))) + (1)) < 6) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((1) + (1))) + (1)) < 6) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((1) + (1)) < 6) AND
        (((0) + (1)) < 5000) AND
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((((1) + (1))) + (1))) + (1))) + (1))) + (1)) AS n,
        ((((((((((((((((((((1) + (1))) + (1))) + (((1) + (1))))) + (1))) + (((((1) + (1))) + (1))))) + (1))) + (((((((1) + (1))) + (1))) + (1))))) + (1))) + (((((((((1) + (1))) + (1))) + (1))) + (1))))) + (1)) AS t,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((((1) + (1))) + (1))) + (1))) + (1)) < 6) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 5000) AND
        (((((((1) + (1))) + (1))) + (1)) < 6) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((1) + (1))) + (1)) < 6) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((1) + (1)) < 6) AND
        (((0) + (1)) < 5000) AND
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_20_T_RecursiveCte.n) + (1)) AS n,
  ((((t_20_T_RecursiveCte.t) + (t_20_T_RecursiveCte.n))) + (1)) AS t,
  ((t_20_T_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_T_RecursiveCte AS t_20_T_RecursiveCte
WHERE
  (t_20_T_RecursiveCte.n < 6) AND
  (t_20_T_RecursiveCte.synalog_step < 5000))
SELECT * FROM (
SELECT
  T_RecursiveCte.n AS n,
  T_RecursiveCte.t AS t
FROM
  t_0_T_RecursiveCte AS T_RecursiveCte
GROUP BY 1, 2
) AS UNUSED_TABLE_NAME ORDER BY n IS NULL, n;
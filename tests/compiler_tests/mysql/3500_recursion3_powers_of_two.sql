-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;
SET SESSION cte_max_recursion_depth = 4294967295;

WITH RECURSIVE t_0_P_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        1 AS x,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((1) * (2)) AS x,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((1) * (2)) < 1000) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((1) * (2))) * (2)) AS x,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((1) * (2))) * (2)) < 1000) AND
        (((0) + (1)) < 10) AND
        (((1) * (2)) < 1000) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((1) * (2))) * (2))) * (2)) AS x,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((1) * (2))) * (2))) * (2)) < 1000) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((((1) * (2))) * (2)) < 1000) AND
        (((0) + (1)) < 10) AND
        (((1) * (2)) < 1000) AND
        (0 < 10) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_9_P_RecursiveCte.x) * (2)) AS x,
  ((t_9_P_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_P_RecursiveCte AS t_9_P_RecursiveCte
WHERE
  (((t_9_P_RecursiveCte.x) * (2)) < 1000) AND
  (t_9_P_RecursiveCte.synalog_step < 10))
SELECT * FROM (
SELECT
  P_RecursiveCte.x AS x
FROM
  t_0_P_RecursiveCte AS P_RecursiveCte
GROUP BY 1
) AS UNUSED_TABLE_NAME ORDER BY x IS NULL, x;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;
SET SESSION cte_max_recursion_depth = 4294967295;

WITH RECURSIVE t_0_F_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        0 AS a,
        1 AS b,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        1 AS a,
        ((0) + (1)) AS b,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((0) + (1)) AS a,
        ((1) + (((0) + (1)))) AS b,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((1) + (((0) + (1)))) AS a,
        ((((0) + (1))) + (((1) + (((0) + (1)))))) AS b,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((1) + (((0) + (1)))) < 20) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((0) + (1))) + (((1) + (((0) + (1)))))) AS a,
        ((((1) + (((0) + (1))))) + (((((0) + (1))) + (((1) + (((0) + (1)))))))) AS b,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((0) + (1))) + (((1) + (((0) + (1)))))) < 20) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((1) + (((0) + (1)))) < 20) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        JSON_VALUE(x_130.value, '$' RETURNING SIGNED ERROR ON ERROR) AS a,
        ((((((0) + (1))) + (((1) + (((0) + (1))))))) + (JSON_VALUE(x_130.value, '$' RETURNING SIGNED ERROR ON ERROR))) AS b,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(((((1) + (((0) + (1))))) + (((((0) + (1))) + (((1) + (((0) + (1))))))))) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_130
      WHERE
        (JSON_VALUE(x_130.value, '$' RETURNING SIGNED ERROR ON ERROR) < 20) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 10) AND
        (((((0) + (1))) + (((1) + (((0) + (1)))))) < 20) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((1) + (((0) + (1)))) < 20) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_20_F_RecursiveCte.b AS a,
  ((t_20_F_RecursiveCte.a) + (t_20_F_RecursiveCte.b)) AS b,
  ((t_20_F_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_F_RecursiveCte AS t_20_F_RecursiveCte
WHERE
  (t_20_F_RecursiveCte.b < 20) AND
  (t_20_F_RecursiveCte.synalog_step < 10))
SELECT * FROM (
SELECT
  F_RecursiveCte.a AS a,
  F_RecursiveCte.b AS b
FROM
  t_0_F_RecursiveCte AS F_RecursiveCte
GROUP BY 1, 2
) AS UNUSED_TABLE_NAME ORDER BY a IS NULL, a, b IS NULL, b;
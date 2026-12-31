-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;
SET SESSION cte_max_recursion_depth = 4294967295;

WITH RECURSIVE t_1_C_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        0 AS i,
        27 AS x,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((0) + (1)) AS i,
        CASE WHEN ((MOD(27, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (27))) + (1)) END AS x,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((0) + (1))) + (1)) AS i,
        CASE WHEN ((MOD(JSON_VALUE(x_44.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_44.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_44.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_44.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_44.value, '$' RETURNING DOUBLE)))) + (1)) END AS x,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(27, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (27))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_44
      WHERE
        (JSON_VALUE(x_44.value, '$' RETURNING DOUBLE) != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((0) + (1))) + (1))) + (1)) AS i,
        CASE WHEN ((MOD(JSON_VALUE(x_67.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_67.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_67.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_67.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_67.value, '$' RETURNING DOUBLE)))) + (1)) END AS x,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(27, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (27))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_66, LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(JSON_VALUE(x_66.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_66.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_66.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_66.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_66.value, '$' RETURNING DOUBLE)))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_67
      WHERE
        (JSON_VALUE(x_67.value, '$' RETURNING DOUBLE) != 1) AND
        (((((0) + (1))) + (1)) < 120) AND
        (JSON_VALUE(x_66.value, '$' RETURNING DOUBLE) != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS i,
        CASE WHEN ((MOD(JSON_VALUE(x_94.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_94.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_94.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_94.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_94.value, '$' RETURNING DOUBLE)))) + (1)) END AS x,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(27, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (27))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_92, LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(JSON_VALUE(x_92.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_92.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_92.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_92.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_92.value, '$' RETURNING DOUBLE)))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_93, LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(JSON_VALUE(x_93.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_93.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_93.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_93.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_93.value, '$' RETURNING DOUBLE)))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_94
      WHERE
        (JSON_VALUE(x_94.value, '$' RETURNING DOUBLE) != 1) AND
        (((((((0) + (1))) + (1))) + (1)) < 120) AND
        (JSON_VALUE(x_93.value, '$' RETURNING DOUBLE) != 1) AND
        (((((0) + (1))) + (1)) < 120) AND
        (JSON_VALUE(x_92.value, '$' RETURNING DOUBLE) != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS i,
        CASE WHEN ((MOD(JSON_VALUE(x_125.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_125.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_125.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_125.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_125.value, '$' RETURNING DOUBLE)))) + (1)) END AS x,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(27, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (27))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_122, LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(JSON_VALUE(x_122.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_122.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_122.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_122.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_122.value, '$' RETURNING DOUBLE)))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_123, LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(JSON_VALUE(x_123.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_123.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_123.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_123.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_123.value, '$' RETURNING DOUBLE)))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_124, LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(CASE WHEN ((MOD(JSON_VALUE(x_124.value, '$' RETURNING DOUBLE), NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((JSON_VALUE(x_124.value, '$' RETURNING DOUBLE)) < 0) <> ((2) < 0) THEN CEIL(CAST(JSON_VALUE(x_124.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(JSON_VALUE(x_124.value, '$' RETURNING DOUBLE) AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (JSON_VALUE(x_124.value, '$' RETURNING DOUBLE)))) + (1)) END) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_125
      WHERE
        (JSON_VALUE(x_125.value, '$' RETURNING DOUBLE) != 1) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 120) AND
        (JSON_VALUE(x_124.value, '$' RETURNING DOUBLE) != 1) AND
        (((((((0) + (1))) + (1))) + (1)) < 120) AND
        (JSON_VALUE(x_123.value, '$' RETURNING DOUBLE) != 1) AND
        (((((0) + (1))) + (1)) < 120) AND
        (JSON_VALUE(x_122.value, '$' RETURNING DOUBLE) != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_21_C_RecursiveCte.i) + (1)) AS i,
  CASE WHEN ((MOD(t_21_C_RecursiveCte.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((t_21_C_RecursiveCte.x) < 0) <> ((2) < 0) THEN CEIL(CAST(t_21_C_RecursiveCte.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(t_21_C_RecursiveCte.x AS DOUBLE) / NULLIF(2, 0)) END) AS SIGNED) ELSE ((((3) * (t_21_C_RecursiveCte.x))) + (1)) END AS x,
  ((t_21_C_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_1_C_RecursiveCte AS t_21_C_RecursiveCte
WHERE
  (t_21_C_RecursiveCte.x != 1) AND
  (t_21_C_RecursiveCte.synalog_step < 120)),
t_0_C AS (SELECT
  C_RecursiveCte.i AS i,
  C_RecursiveCte.x AS x
FROM
  t_1_C_RecursiveCte AS C_RecursiveCte
GROUP BY 1, 2)
SELECT
  MAX(C.x) AS m
FROM
  t_0_C AS C;
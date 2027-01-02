-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_2_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      JSON_ARRAY(1, 2, 3) AS l
   UNION ALL
  
    SELECT
      2 AS k,
      JSON_ARRAY() AS l
   UNION ALL
  
    SELECT
      3 AS k,
      JSON_ARRAY(7) AS l
   UNION ALL
  
    SELECT
      4 AS k,
      JSON_ARRAY(5, 5, 9, 1) AS l
   UNION ALL
  
    SELECT
      5 AS k,
      CAST(NULL AS JSON) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  t_0_L.k AS k,
  (SELECT
  JSON_VALUE(JSON_EXTRACT(CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY(JSON_VALUE(x_6.value, '$' RETURNING SIGNED ERROR ON ERROR)), '$[0]') ORDER BY COALESCE(ABS(((((JSON_VALUE(x_6.value, '$' RETURNING SIGNED ERROR ON ERROR)) * (JSON_VALUE(x_6.value, '$' RETURNING SIGNED ERROR ON ERROR)))) - (20)))) IS NULL ASC, COALESCE(ABS(((((JSON_VALUE(x_6.value, '$' RETURNING SIGNED ERROR ON ERROR)) * (JSON_VALUE(x_6.value, '$' RETURNING SIGNED ERROR ON ERROR)))) - (20)))) ASC, COALESCE(JSON_VALUE(x_6.value, '$' RETURNING SIGNED ERROR ON ERROR)) IS NULL ASC, COALESCE(JSON_VALUE(x_6.value, '$' RETURNING SIGNED ERROR ON ERROR)) ASC SEPARATOR ','), ']') AS JSON), '$[0]'), '$' RETURNING SIGNED ERROR ON ERROR) AS synalog_value
FROM
  LATERAL (SELECT synalog_u.value FROM (SELECT t_0_L.l AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_6) AS v
FROM
  t_2_L AS t_0_L
) AS UNUSED_TABLE_NAME ORDER BY k IS NULL, k;
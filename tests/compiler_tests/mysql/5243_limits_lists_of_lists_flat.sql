-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      JSON_ARRAY(JSON_ARRAY(1, 2), JSON_ARRAY(3)) AS l
   UNION ALL
  
    SELECT
      2 AS i,
      JSON_ARRAY(JSON_ARRAY(3), JSON_ARRAY(1)) AS l
   UNION ALL
  
    SELECT
      3 AS i,
      JSON_ARRAY(JSON_ARRAY(7)) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  t_0_L.i AS i,
  JSON_VALUE(x_5.value, '$' RETURNING SIGNED ERROR ON ERROR) AS x
FROM
  t_1_L AS t_0_L, LATERAL (SELECT synalog_u.value FROM (SELECT t_0_L.l AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_4, LATERAL (SELECT synalog_u.value FROM (SELECT NULLIF(x_4.value, CAST('null' AS JSON)) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_5
) AS UNUSED_TABLE_NAME ORDER BY i IS NULL, i, x IS NULL, x;
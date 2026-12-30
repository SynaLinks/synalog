-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      JSON_OBJECT('items', JSON_ARRAY(JSON_OBJECT('n', 'p'), JSON_OBJECT('n', 'q')), 'name', 'a') AS r
   UNION ALL
  
    SELECT
      JSON_OBJECT('items', JSON_ARRAY(JSON_OBJECT('n', 'r')), 'name', 'b') AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  (JSON_UNQUOTE(NULLIF(JSON_EXTRACT(T.r, '$."name"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS name,
  (JSON_UNQUOTE(NULLIF(JSON_EXTRACT(NULLIF(x_1.value, CAST('null' AS JSON)), '$."n"'), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS item
FROM
  t_0_T AS T, LATERAL (SELECT synalog_u.value FROM (SELECT NULLIF(JSON_EXTRACT(T.r, '$."items"'), CAST('null' AS JSON)) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_1
) AS UNUSED_TABLE_NAME ORDER BY name IS NULL, name, item IS NULL, item;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_2_Region AS (SELECT * FROM (
  
    SELECT
      'north' AS name
   UNION ALL
  
    SELECT
      'center' AS name
   UNION ALL
  
    SELECT
      'south' AS name
  
) AS UNUSED_TABLE_NAME  ),
t_3_Color AS (SELECT * FROM (
  
    SELECT
      'red' AS name
   UNION ALL
  
    SELECT
      'green' AS name
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  t_0_Region.name AS region,
  t_1_Color.name AS color
FROM
  t_2_Region AS t_0_Region, t_3_Color AS t_1_Color
) AS UNUSED_TABLE_NAME ORDER BY region IS NULL, region, color IS NULL, color;
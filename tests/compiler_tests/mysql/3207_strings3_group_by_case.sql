-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      'a' AS w
   UNION ALL
  
    SELECT
      2 AS k,
      'A' AS w
   UNION ALL
  
    SELECT
      3 AS k,
      'a' AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  V.w AS w,
  SUM(1) AS n
FROM
  t_0_V AS V
GROUP BY 1
) AS UNUSED_TABLE_NAME ORDER BY w IS NULL, w;
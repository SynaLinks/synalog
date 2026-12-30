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
      'b' AS s,
      3 AS n
   UNION ALL
  
    SELECT
      'a' AS s,
      1 AS n
   UNION ALL
  
    SELECT
      'a' AS s,
      2 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  V.s AS s,
  V.n AS n
FROM
  t_0_V AS V
) AS UNUSED_TABLE_NAME ORDER BY s IS NULL, s, n desc;
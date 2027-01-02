-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      0.0e0 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      -0.0e0 AS x
   UNION ALL
  
    SELECT
      3 AS i,
      ((0.0e0) * (-1)) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  F.i AS i
FROM
  t_0_F AS F
WHERE
  (F.x = 0)
) AS UNUSED_TABLE_NAME ORDER BY i IS NULL, i;
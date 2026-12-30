-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_0_R AS (SELECT * FROM (
  
    SELECT
      'a' AS k,
      7 AS v
   UNION ALL
  
    SELECT
      'a' AS k,
      7 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  R.k AS k,
  MIN(R.v) AS v
FROM
  t_0_R AS R
GROUP BY 1;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_0_Value AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      1 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      2 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      ((null) + (1)) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  Value.id AS id,
  Value.x AS x,
  CASE WHEN (Value.x MEMBER OF (JSON_ARRAY(2, null))) THEN 1 ELSE 0 END AS found,
  CASE WHEN NOT (Value.x MEMBER OF (JSON_ARRAY(2, null))) THEN 1 ELSE 0 END AS missing
FROM
  t_0_Value AS Value
) AS UNUSED_TABLE_NAME ORDER BY id IS NULL, id;
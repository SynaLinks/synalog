-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_0_C AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'AB-001' AS code,
      'north' AS zone,
      12.5e0 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      'AB-017' AS code,
      'south' AS zone,
      -3.75e0 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      'XY-200' AS code,
      'north' AS zone,
      0.0e0 AS x
   UNION ALL
  
    SELECT
      4 AS id,
      'XY-031' AS code,
      'east' AS zone,
      7.0e0 AS x
   UNION ALL
  
    SELECT
      5 AS id,
      'QZ-999' AS code,
      'south' AS zone,
      -12.25e0 AS x
   UNION ALL
  
    SELECT
      6 AS id,
      'AB-120' AS code,
      'east' AS zone,
      99.9e0 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  REGEXP_SUBSTR(C.code, '^[A-Z]+') AS pre,
  (SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT REGEXP_SUBSTR(C.code, '[0-9]+$') AS synalog_v) AS synalog_m) AS n
FROM
  t_0_C AS C
WHERE
  (C.id = 5);
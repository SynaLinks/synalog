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
      '12' AS s
   UNION ALL
  
    SELECT
      2 AS i,
      '1.255' AS s
   UNION ALL
  
    SELECT
      3 AS i,
      'abc' AS s
   UNION ALL
  
    SELECT
      4 AS i,
      null AS s
   UNION ALL
  
    SELECT
      5 AS i,
      '12345' AS s
   UNION ALL
  
    SELECT
      6 AS i,
      '9223372036854775807' AS s
   UNION ALL
  
    SELECT
      7 AS i,
      '9223372036854775808' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  F.i AS i,
  (SELECT CASE WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) END FROM (SELECT CAST(F.s AS CHAR) AS synalog_v) AS synalog_m) AS n,
  (SELECT CASE WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ABS(ROUND(CAST(synalog_v AS DECIMAL(65,30)), 2)) < 1e3 THEN CAST(synalog_v AS DECIMAL(5, 2)) END FROM (SELECT CAST(F.s AS CHAR) AS synalog_v) AS synalog_m) AS x
FROM
  t_0_F AS F
) AS UNUSED_TABLE_NAME ORDER BY i IS NULL, i;
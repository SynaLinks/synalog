-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

SELECT * FROM (
SELECT
  (JSON_UNQUOTE(NULLIF(x_3.value, CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS d,
  (SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR((JSON_UNQUOTE(NULLIF(x_3.value, CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin), 9, 2) AS synalog_v) AS synalog_m) AS p
FROM
  LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY('2024-03-09', '2023-11-30', '2024-01-15') AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_3
) AS UNUSED_TABLE_NAME ORDER BY d IS NULL, d;
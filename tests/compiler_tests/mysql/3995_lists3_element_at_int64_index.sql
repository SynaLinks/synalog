-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

SELECT
  JSON_VALUE((CASE WHEN (SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT '1' AS synalog_v) AS synalog_m) < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(10, 20, 30), CONCAT('$[', (SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT '1' AS synalog_v) AS synalog_m), ']')) END), '$' RETURNING SIGNED ERROR ON ERROR) AS e,
  (JSON_UNQUOTE(NULLIF((CASE WHEN CAST(SIGN(1.0e0) * FLOOR(ABS(1.0e0) + 0.5) AS SIGNED) < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY('a', 'b'), CONCAT('$[', CAST(SIGN(1.0e0) * FLOOR(ABS(1.0e0) + 0.5) AS SIGNED), ']')) END), CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin) AS f,
  JSON_VALUE((CASE WHEN CAST(5 AS SIGNED) < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(1), CONCAT('$[', CAST(5 AS SIGNED), ']')) END), '$' RETURNING SIGNED ERROR ON ERROR) AS g;
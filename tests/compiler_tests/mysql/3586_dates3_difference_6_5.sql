-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_7_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      '2024-01-01' AS d
   UNION ALL
  
    SELECT
      2 AS id,
      '2024-02-28' AS d
   UNION ALL
  
    SELECT
      3 AS id,
      '2024-02-29' AS d
   UNION ALL
  
    SELECT
      4 AS id,
      '2023-03-01' AS d
   UNION ALL
  
    SELECT
      5 AS id,
      '2000-12-31' AS d
   UNION ALL
  
    SELECT
      6 AS id,
      '1999-07-15' AS d
   UNION ALL
  
    SELECT
      7 AS id,
      '2026-10-06' AS d
   UNION ALL
  
    SELECT
      8 AS id,
      '1970-01-01' AS d
   UNION ALL
  
    SELECT
      9 AS id,
      '2100-02-28' AS d
   UNION ALL
  
    SELECT
      10 AS id,
      '2004-08-09' AS d
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ((((((((((((((365) * ((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 1, 4) AS synalog_v) AS synalog_m)) - (1970))))) + (((((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 1, 4) AS synalog_v) AS synalog_m)) - (1969))) DIV NULLIF(4, 0)) - (((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 1, 4) AS synalog_v) AS synalog_m)) - (1901))) DIV NULLIF(100, 0)))))) + (((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 1, 4) AS synalog_v) AS synalog_m)) - (1601))) DIV NULLIF(400, 0)))) + (CASE WHEN (((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 6, 2) AS synalog_v) AS synalog_m) > 2) AND ((((MOD((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 1, 4) AS synalog_v) AS synalog_m), NULLIF(4, 0))) = 0) AND ((MOD((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 1, 4) AS synalog_v) AS synalog_m), NULLIF(100, 0))) != 0)) OR ((MOD((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 1, 4) AS synalog_v) AS synalog_m), NULLIF(400, 0))) = 0))) THEN 1 ELSE 0 END))) + (JSON_VALUE((CASE WHEN (((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 6, 2) AS synalog_v) AS synalog_m)) - (1)) < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334), CONCAT('$[', (((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 6, 2) AS synalog_v) AS synalog_m)) - (1)), ']')) END), '$' RETURNING SIGNED ERROR ON ERROR)))) + ((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(t_0_V.d, 9, 2) AS synalog_v) AS synalog_m)) - (1))))) - (((((((((((((365) * ((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 1, 4) AS synalog_v) AS synalog_m)) - (1970))))) + (((((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 1, 4) AS synalog_v) AS synalog_m)) - (1969))) DIV NULLIF(4, 0)) - (((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 1, 4) AS synalog_v) AS synalog_m)) - (1901))) DIV NULLIF(100, 0)))))) + (((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 1, 4) AS synalog_v) AS synalog_m)) - (1601))) DIV NULLIF(400, 0)))) + (CASE WHEN (((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 6, 2) AS synalog_v) AS synalog_m) > 2) AND ((((MOD((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 1, 4) AS synalog_v) AS synalog_m), NULLIF(4, 0))) = 0) AND ((MOD((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 1, 4) AS synalog_v) AS synalog_m), NULLIF(100, 0))) != 0)) OR ((MOD((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 1, 4) AS synalog_v) AS synalog_m), NULLIF(400, 0))) = 0))) THEN 1 ELSE 0 END))) + (JSON_VALUE((CASE WHEN (((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 6, 2) AS synalog_v) AS synalog_m)) - (1)) < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334), CONCAT('$[', (((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 6, 2) AS synalog_v) AS synalog_m)) - (1)), ']')) END), '$' RETURNING SIGNED ERROR ON ERROR)))) + ((((SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v REGEXP '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED) ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END FROM (SELECT SUBSTR(V.d, 9, 2) AS synalog_v) AS synalog_m)) - (1)))))) AS n
FROM
  t_7_V AS V, t_7_V AS t_0_V
WHERE
  (V.id = 6) AND
  (t_0_V.id = 5);
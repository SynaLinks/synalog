-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION cte_max_recursion_depth = 4294967295;

WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      'kitten' AS a,
      'sitting' AS b
   UNION ALL
  
    SELECT
      2 AS k,
      '' AS a,
      '' AS b
   UNION ALL
  
    SELECT
      3 AS k,
      'abc' AS a,
      '' AS b
   UNION ALL
  
    SELECT
      4 AS k,
      '' AS a,
      'abc' AS b
   UNION ALL
  
    SELECT
      5 AS k,
      'café' AS a,
      'cafe' AS b
   UNION ALL
  
    SELECT
      6 AS k,
      'martha' AS a,
      'marhta' AS b
   UNION ALL
  
    SELECT
      7 AS k,
      'dixon' AS a,
      'dicksonx' AS b
   UNION ALL
  
    SELECT
      8 AS k,
      'abcxxx' AS a,
      'bcaxxx' AS b
   UNION ALL
  
    SELECT
      9 AS k,
      'ab' AS a,
      'ac' AS b
   UNION ALL
  
    SELECT
      10 AS k,
      'same' AS a,
      'same' AS b
   UNION ALL
  
    SELECT
      11 AS k,
      '日本語' AS a,
      '日本' AS b
   UNION ALL
  
    SELECT
      12 AS k,
      'Ab' AS a,
      'ab' AS b
   UNION ALL
  
    SELECT
      13 AS k,
      'dwayne' AS a,
      'duane' AS b
   UNION ALL
  
    SELECT
      14 AS k,
      null AS a,
      'a' AS b
   UNION ALL
  
    SELECT
      15 AS k,
      'a' AS a,
      null AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT * FROM (
SELECT
  P.k AS k
FROM
  t_0_P AS P
WHERE
  ((SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 THEN synalog_m WHEN synalog_m = 0 THEN synalog_n ELSE (WITH RECURSIVE synalog_l(i, j, r, d) AS (SELECT 1, 1, CAST(CONCAT('[', REPEAT('0,', synalog_m), '0]') AS JSON), 0 UNION ALL SELECT CASE WHEN j = synalog_m THEN i + 1 ELSE i END, j % synalog_m + 1, JSON_SET(r, CONCAT('$[', j, ']'), LEAST(CASE WHEN i = 1 THEN j ELSE JSON_EXTRACT(r, CONCAT('$[', j, ']')) END + 1, CASE WHEN j = 1 THEN i ELSE JSON_EXTRACT(r, CONCAT('$[', j - 1, ']')) END + 1, CASE WHEN j = 1 THEN i - 1 ELSE d END + CASE WHEN SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN 0 ELSE 1 END)), CASE WHEN i = 1 THEN j ELSE JSON_EXTRACT(r, CONCAT('$[', j, ']')) END FROM synalog_l WHERE i <= synalog_n) SELECT CAST(JSON_EXTRACT(r, CONCAT('$[', synalog_m, ']')) AS SIGNED) FROM synalog_l WHERE i > synalog_n) END FROM (SELECT synalog_a, synalog_b, CHAR_LENGTH(synalog_a) AS synalog_n, CHAR_LENGTH(synalog_b) AS synalog_m FROM (SELECT CONVERT(P.a USING utf8mb4) COLLATE utf8mb4_0900_bin AS synalog_a, CONVERT(P.b USING utf8mb4) COLLATE utf8mb4_0900_bin AS synalog_b) AS synalog_s) AS synalog_t) <= 1) AND
  ((SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 AND synalog_m = 0 THEN CAST(1 AS DOUBLE) WHEN synalog_n = 0 OR synalog_m = 0 THEN CAST(0 AS DOUBLE) ELSE (WITH RECURSIVE synalog_w(i, j, s, h, x) AS (SELECT 1, 1, CONCAT(REPEAT('0', synalog_m), SUBSTR(synalog_a, 1, 0)), 0, 0 UNION ALL SELECT CASE WHEN j = synalog_m THEN i + 1 ELSE i END, j % synalog_m + 1, CASE WHEN i <= synalog_n AND h = 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN CONCAT(SUBSTR(s, 1, j - 1), '1', SUBSTR(s, j + 1), SUBSTR(synalog_a, i, 1)) ELSE s END, CASE WHEN j = synalog_m THEN 0 WHEN i <= synalog_n AND h = 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN 1 ELSE h END, x + CASE WHEN i > synalog_n AND SUBSTR(s, j, 1) = '1' AND SUBSTR(synalog_b, j, 1) <> SUBSTR(s, synalog_m + j - CHAR_LENGTH(REPLACE(SUBSTR(s, 1, j), '1', '')), 1) THEN 1 ELSE 0 END FROM synalog_w WHERE i <= synalog_n + 1) SELECT CASE WHEN synalog_c = 0 THEN CAST(0 AS DOUBLE) WHEN synalog_j > 0.7 THEN synalog_j + synalog_p * (1 - synalog_j) / 10 ELSE synalog_j END FROM (SELECT synalog_c, (CAST(synalog_c AS DOUBLE) / synalog_n + CAST(synalog_c AS DOUBLE) / synalog_m + CAST(synalog_c - x DIV 2 AS DOUBLE) / synalog_c) / 3 AS synalog_j FROM (SELECT CHAR_LENGTH(s) - synalog_m AS synalog_c, x FROM synalog_w WHERE i > synalog_n + 1) AS synalog_e) AS synalog_f) END FROM (SELECT synalog_a, synalog_b, synalog_n, synalog_m, GREATEST(GREATEST(synalog_n, synalog_m) DIV 2 - 1, 0) AS synalog_r, CASE WHEN LEAST(synalog_n, synalog_m) >= 1 AND SUBSTR(synalog_a, 1, 1) = SUBSTR(synalog_b, 1, 1) THEN 1 ELSE 0 END + CASE WHEN LEAST(synalog_n, synalog_m) >= 2 AND SUBSTR(synalog_a, 1, 2) = SUBSTR(synalog_b, 1, 2) THEN 1 ELSE 0 END + CASE WHEN LEAST(synalog_n, synalog_m) >= 3 AND SUBSTR(synalog_a, 1, 3) = SUBSTR(synalog_b, 1, 3) THEN 1 ELSE 0 END + CASE WHEN LEAST(synalog_n, synalog_m) >= 4 AND SUBSTR(synalog_a, 1, 4) = SUBSTR(synalog_b, 1, 4) THEN 1 ELSE 0 END AS synalog_p FROM (SELECT synalog_a, synalog_b, CHAR_LENGTH(synalog_a) AS synalog_n, CHAR_LENGTH(synalog_b) AS synalog_m FROM (SELECT CONVERT(P.a USING utf8mb4) COLLATE utf8mb4_0900_bin AS synalog_a, CONVERT(P.b USING utf8mb4) COLLATE utf8mb4_0900_bin AS synalog_b) AS synalog_s) AS synalog_t) AS synalog_u) > 0.8e0)
) AS UNUSED_TABLE_NAME ORDER BY k IS NULL, k;
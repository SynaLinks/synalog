-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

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
SELECT
  P.k AS k
FROM
  t_0_P AS P
WHERE
  ((SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 THEN synalog_m WHEN synalog_m = 0 THEN synalog_n ELSE (WITH RECURSIVE synalog_l(i, j, r, d) AS (SELECT 1, 1, '[' || REPLACE(HEX(ZEROBLOB(synalog_m)), '00', '0,') || '0]', 0 UNION ALL SELECT CASE WHEN j = synalog_m THEN i + 1 ELSE i END, j % synalog_m + 1, JSON_SET(r, '$[' || j || ']', MIN(CASE WHEN i = 1 THEN j ELSE JSON_EXTRACT(r, '$[' || j || ']') END + 1, CASE WHEN j = 1 THEN i ELSE JSON_EXTRACT(r, '$[' || (j - 1) || ']') END + 1, CASE WHEN j = 1 THEN i - 1 ELSE d END + (SUBSTR(synalog_a, i, 1) <> SUBSTR(synalog_b, j, 1)))), CASE WHEN i = 1 THEN j ELSE JSON_EXTRACT(r, '$[' || j || ']') END FROM synalog_l WHERE i <= synalog_n) SELECT JSON_EXTRACT(r, '$[' || synalog_m || ']') FROM synalog_l WHERE i > synalog_n) END FROM (SELECT synalog_a, synalog_b, LENGTH(synalog_a) AS synalog_n, LENGTH(synalog_b) AS synalog_m FROM (SELECT P.a AS synalog_a, P.b AS synalog_b))) <= 1) AND
  ((SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 AND synalog_m = 0 THEN 1.0 WHEN synalog_n = 0 OR synalog_m = 0 THEN 0.0 ELSE (WITH RECURSIVE synalog_w(i, j, s, h, x) AS (SELECT 1, 1, REPLACE(HEX(ZEROBLOB(synalog_m)), '00', '0'), 0, 0 UNION ALL SELECT CASE WHEN j = synalog_m THEN i + 1 ELSE i END, j % synalog_m + 1, CASE WHEN i <= synalog_n AND h = 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN SUBSTR(s, 1, j - 1) || '1' || SUBSTR(s, j + 1) || SUBSTR(synalog_a, i, 1) ELSE s END, CASE WHEN j = synalog_m THEN 0 WHEN i <= synalog_n AND h = 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN 1 ELSE h END, x + (i > synalog_n AND SUBSTR(s, j, 1) = '1' AND SUBSTR(synalog_b, j, 1) <> SUBSTR(s, synalog_m + j - LENGTH(REPLACE(SUBSTR(s, 1, j), '1', '')), 1)) FROM synalog_w WHERE i <= synalog_n + 1) SELECT CASE WHEN synalog_c = 0 THEN 0.0 WHEN synalog_j > 0.7 THEN synalog_j + synalog_p * (1 - synalog_j) / 10 ELSE synalog_j END FROM (SELECT synalog_c, (CAST(synalog_c AS REAL) / synalog_n + CAST(synalog_c AS REAL) / synalog_m + CAST(synalog_c - x / 2 AS REAL) / synalog_c) / 3 AS synalog_j FROM (SELECT LENGTH(s) - synalog_m AS synalog_c, x FROM synalog_w WHERE i > synalog_n + 1))) END FROM (SELECT synalog_a, synalog_b, synalog_n, synalog_m, MAX(MAX(synalog_n, synalog_m) / 2 - 1, 0) AS synalog_r, (SUBSTR(synalog_a, 1, 1) = SUBSTR(synalog_b, 1, 1) AND MIN(synalog_n, synalog_m) >= 1) + (SUBSTR(synalog_a, 1, 2) = SUBSTR(synalog_b, 1, 2) AND MIN(synalog_n, synalog_m) >= 2) + (SUBSTR(synalog_a, 1, 3) = SUBSTR(synalog_b, 1, 3) AND MIN(synalog_n, synalog_m) >= 3) + (SUBSTR(synalog_a, 1, 4) = SUBSTR(synalog_b, 1, 4) AND MIN(synalog_n, synalog_m) >= 4) AS synalog_p FROM (SELECT synalog_a, synalog_b, LENGTH(synalog_a) AS synalog_n, LENGTH(synalog_b) AS synalog_m FROM (SELECT P.a AS synalog_a, P.b AS synalog_b)))) > 0.8) ORDER BY k NULLS LAST;
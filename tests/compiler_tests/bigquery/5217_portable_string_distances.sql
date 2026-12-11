-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      "kitten" AS a,
      "sitting" AS b
   UNION ALL
  
    SELECT
      2 AS k,
      "" AS a,
      "" AS b
   UNION ALL
  
    SELECT
      3 AS k,
      "abc" AS a,
      "" AS b
   UNION ALL
  
    SELECT
      4 AS k,
      "" AS a,
      "abc" AS b
   UNION ALL
  
    SELECT
      5 AS k,
      "café" AS a,
      "cafe" AS b
   UNION ALL
  
    SELECT
      6 AS k,
      "martha" AS a,
      "marhta" AS b
   UNION ALL
  
    SELECT
      7 AS k,
      "dixon" AS a,
      "dicksonx" AS b
   UNION ALL
  
    SELECT
      8 AS k,
      "abcxxx" AS a,
      "bcaxxx" AS b
   UNION ALL
  
    SELECT
      9 AS k,
      "ab" AS a,
      "ac" AS b
   UNION ALL
  
    SELECT
      10 AS k,
      "same" AS a,
      "same" AS b
   UNION ALL
  
    SELECT
      11 AS k,
      "日本語" AS a,
      "日本" AS b
   UNION ALL
  
    SELECT
      12 AS k,
      "Ab" AS a,
      "ab" AS b
   UNION ALL
  
    SELECT
      13 AS k,
      "dwayne" AS a,
      "duane" AS b
   UNION ALL
  
    SELECT
      14 AS k,
      null AS a,
      "a" AS b
   UNION ALL
  
    SELECT
      15 AS k,
      "a" AS a,
      null AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.k AS k
FROM
  t_0_P AS P
WHERE
  (EDIT_DISTANCE(P.a, P.b) <= 1) AND
  ((SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 AND synalog_m = 0 THEN 1.0 WHEN synalog_n = 0 OR synalog_m = 0 THEN 0.0 ELSE (WITH RECURSIVE synalog_w AS (SELECT 0 AS i, REPEAT('0', synalog_m) AS s UNION ALL SELECT i + 1, COALESCE((SELECT SUBSTR(s, 1, j - 1) || '1' || SUBSTR(s, j + 1) || SUBSTR(synalog_a, i + 1, 1) FROM UNNEST(GENERATE_ARRAY(1, synalog_m)) AS j WHERE ABS(i + 1 - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_b, j, 1) = SUBSTR(synalog_a, i + 1, 1) ORDER BY j LIMIT 1), s) FROM synalog_w WHERE i < synalog_n) SELECT CASE WHEN synalog_c = 0 THEN 0.0 WHEN synalog_j > 0.7 THEN synalog_j + synalog_p * (1 - synalog_j) / 10 ELSE synalog_j END FROM (SELECT synalog_c, (CAST(synalog_c AS FLOAT64) / synalog_n + CAST(synalog_c AS FLOAT64) / synalog_m + CAST(synalog_c - DIV(x, 2) AS FLOAT64) / synalog_c) / 3 AS synalog_j FROM (SELECT LENGTH(s) - synalog_m AS synalog_c, (SELECT COUNTIF(SUBSTR(s, j, 1) = '1' AND SUBSTR(synalog_b, j, 1) <> SUBSTR(s, synalog_m + j - LENGTH(REPLACE(SUBSTR(s, 1, j), '1', '')), 1)) FROM UNNEST(GENERATE_ARRAY(1, synalog_m)) AS j) AS x FROM synalog_w WHERE i = synalog_n))) END FROM (SELECT synalog_a, synalog_b, synalog_n, synalog_m, GREATEST(DIV(GREATEST(synalog_n, synalog_m), 2) - 1, 0) AS synalog_r, IF(LEAST(synalog_n, synalog_m) >= 1 AND SUBSTR(synalog_a, 1, 1) = SUBSTR(synalog_b, 1, 1), 1, 0) + IF(LEAST(synalog_n, synalog_m) >= 2 AND SUBSTR(synalog_a, 1, 2) = SUBSTR(synalog_b, 1, 2), 1, 0) + IF(LEAST(synalog_n, synalog_m) >= 3 AND SUBSTR(synalog_a, 1, 3) = SUBSTR(synalog_b, 1, 3), 1, 0) + IF(LEAST(synalog_n, synalog_m) >= 4 AND SUBSTR(synalog_a, 1, 4) = SUBSTR(synalog_b, 1, 4), 1, 0) AS synalog_p FROM (SELECT synalog_t.synalog_a, synalog_t.synalog_b, LENGTH(synalog_t.synalog_a) AS synalog_n, LENGTH(synalog_t.synalog_b) AS synalog_m FROM UNNEST([STRUCT(CAST(P.a AS STRING) AS synalog_a, CAST(P.b AS STRING) AS synalog_b)]) AS synalog_t))) > 0.8) ORDER BY k NULLS LAST;
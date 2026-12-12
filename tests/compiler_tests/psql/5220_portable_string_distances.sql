-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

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
      CAST(null AS text) AS a,
      'a' AS b
   UNION ALL
  
    SELECT
      15 AS k,
      'a' AS a,
      CAST(null AS text) AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.k AS k
FROM
  t_0_P AS P
WHERE
  ((SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 THEN synalog_m WHEN synalog_m = 0 THEN synalog_n ELSE (WITH RECURSIVE synalog_l(i, j, r, d) AS (SELECT 1, 1, ARRAY_FILL(0, ARRAY[synalog_m + 1]), 0 UNION ALL SELECT CASE WHEN j = synalog_m THEN i + 1 ELSE i END, j % synalog_m + 1, r[1:j] || LEAST(CASE WHEN i = 1 THEN j ELSE r[j + 1] END + 1, CASE WHEN j = 1 THEN i ELSE r[j] END + 1, CASE WHEN j = 1 THEN i - 1 ELSE d END + CASE WHEN SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN 0 ELSE 1 END) || r[j + 2:], CASE WHEN i = 1 THEN j ELSE r[j + 1] END FROM synalog_l WHERE i <= synalog_n) SELECT r[synalog_m + 1] FROM synalog_l WHERE i > synalog_n) END FROM (SELECT synalog_a, synalog_b, LENGTH(synalog_a) AS synalog_n, LENGTH(synalog_b) AS synalog_m FROM (SELECT P.a AS synalog_a, P.b AS synalog_b) AS synalog_s) AS synalog_t) <= 1) AND
  ((SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 AND synalog_m = 0 THEN CAST(1 AS double precision) WHEN synalog_n = 0 OR synalog_m = 0 THEN CAST(0 AS double precision) ELSE (WITH RECURSIVE synalog_w(i, j, s, h, x) AS (SELECT 1, 1, REPEAT('0', synalog_m), 0, 0 UNION ALL SELECT CASE WHEN j = synalog_m THEN i + 1 ELSE i END, j % synalog_m + 1, CASE WHEN i <= synalog_n AND h = 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN SUBSTR(s, 1, j - 1) || '1' || SUBSTR(s, j + 1) || SUBSTR(synalog_a, i, 1) ELSE s END, CASE WHEN j = synalog_m THEN 0 WHEN i <= synalog_n AND h = 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN 1 ELSE h END, x + CASE WHEN i > synalog_n AND SUBSTR(s, j, 1) = '1' AND SUBSTR(synalog_b, j, 1) <> SUBSTR(s, synalog_m + j - LENGTH(REPLACE(SUBSTR(s, 1, j), '1', '')), 1) THEN 1 ELSE 0 END FROM synalog_w WHERE i <= synalog_n + 1) SELECT CASE WHEN synalog_c = 0 THEN CAST(0 AS double precision) WHEN synalog_j > 0.7 THEN synalog_j + synalog_p * (1 - synalog_j) / 10 ELSE synalog_j END FROM (SELECT synalog_c, (CAST(synalog_c AS double precision) / synalog_n + CAST(synalog_c AS double precision) / synalog_m + CAST(synalog_c - x / 2 AS double precision) / synalog_c) / 3 AS synalog_j FROM (SELECT LENGTH(s) - synalog_m AS synalog_c, x FROM synalog_w WHERE i > synalog_n + 1) AS synalog_e) AS synalog_f) END FROM (SELECT synalog_a, synalog_b, synalog_n, synalog_m, GREATEST(GREATEST(synalog_n, synalog_m) / 2 - 1, 0) AS synalog_r, CASE WHEN LEAST(synalog_n, synalog_m) >= 1 AND SUBSTR(synalog_a, 1, 1) = SUBSTR(synalog_b, 1, 1) THEN 1 ELSE 0 END + CASE WHEN LEAST(synalog_n, synalog_m) >= 2 AND SUBSTR(synalog_a, 1, 2) = SUBSTR(synalog_b, 1, 2) THEN 1 ELSE 0 END + CASE WHEN LEAST(synalog_n, synalog_m) >= 3 AND SUBSTR(synalog_a, 1, 3) = SUBSTR(synalog_b, 1, 3) THEN 1 ELSE 0 END + CASE WHEN LEAST(synalog_n, synalog_m) >= 4 AND SUBSTR(synalog_a, 1, 4) = SUBSTR(synalog_b, 1, 4) THEN 1 ELSE 0 END AS synalog_p FROM (SELECT synalog_a, synalog_b, LENGTH(synalog_a) AS synalog_n, LENGTH(synalog_b) AS synalog_m FROM (SELECT P.a AS synalog_a, P.b AS synalog_b) AS synalog_s) AS synalog_t) AS synalog_u) > CAST(0.8 AS double precision)) ORDER BY k;
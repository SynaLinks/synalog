-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_levenshtein(a STRING, b STRING) RETURNS INT64 LANGUAGE js AS "if (a === null || b === null) return null; const x = Array.from(a), y = Array.from(b); let p = []; for (let j = 0; j <= y.length; j++) p.push(j); for (let i = 1; i <= x.length; i++) { const c = [i]; for (let j = 1; j <= y.length; j++) c.push(Math.min(p[j] + 1, c[j - 1] + 1, p[j - 1] + (x[i - 1] === y[j - 1] ? 0 : 1))); p = c; } return p[y.length];";
CREATE TEMP FUNCTION IF NOT EXISTS synalog_jaro_winkler(a STRING, b STRING) RETURNS FLOAT64 LANGUAGE js AS "if (a === null || b === null) return null; const x = Array.from(a), y = Array.from(b), n = x.length, m = y.length; if (n === 0 && m === 0) return 1; if (n === 0 || m === 0) return 0; const w = Math.max(Math.floor(Math.max(n, m) / 2) - 1, 0), taken = new Array(m).fill(false), ma = []; for (let i = 0; i < n; i++) { for (let j = Math.max(0, i - w); j < Math.min(m, i + w + 1); j++) { if (!taken[j] && y[j] === x[i]) { taken[j] = true; ma.push(x[i]); break; } } } const c = ma.length; if (c === 0) return 0; let k = 0, o = 0; for (let j = 0; j < m; j++) if (taken[j]) { if (y[j] !== ma[k]) o++; k++; } const jaro = (c / n + c / m + (c - Math.floor(o / 2)) / c) / 3; if (jaro <= 0.7) return jaro; let p = 0; while (p < Math.min(4, n, m) && x[p] === y[p]) p++; return jaro + p * (1 - jaro) / 10;";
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
  (synalog_levenshtein(P.a, P.b) <= 1) AND
  (synalog_jaro_winkler(P.a, P.b) > 0.8) ORDER BY k NULLS LAST;
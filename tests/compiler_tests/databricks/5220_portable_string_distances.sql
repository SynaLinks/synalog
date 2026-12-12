-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_P AS (SELECT * FROM VALUES
  (1, "kitten", "sitting"),
  (2, "", ""),
  (3, "abc", ""),
  (4, "", "abc"),
  (5, "café", "cafe"),
  (6, "martha", "marhta"),
  (7, "dixon", "dicksonx"),
  (8, "abcxxx", "bcaxxx"),
  (9, "ab", "ac"),
  (10, "same", "same"),
  (11, "日本語", "日本"),
  (12, "Ab", "ab"),
  (13, "dwayne", "duane"),
  (14, null, "a"),
  (15, "a", null)
AS UNUSED_TABLE_NAME(k, a, b))
SELECT
  P.k AS k
FROM
  t_0_P AS P
WHERE
  (levenshtein(P.a, P.b) <= 1) AND
  (transform(array(CAST(P.a AS STRING)), synalog_a -> transform(array(CAST(P.b AS STRING)), synalog_b -> (CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN length(synalog_a) = 0 AND length(synalog_b) = 0 THEN CAST(1 AS DOUBLE) WHEN length(synalog_a) = 0 OR length(synalog_b) = 0 THEN CAST(0 AS DOUBLE) ELSE transform(array(aggregate(sequence(1, length(synalog_a)), rpad('', length(synalog_b), '0'), (synalog_s, i) -> transform(array(array_min(filter(sequence(1, length(synalog_b)), j -> abs(i - j) <= greatest(greatest(length(synalog_a), length(synalog_b)) div 2 - 1, 0) AND substr(synalog_s, j, 1) = '0' AND substr(synalog_b, j, 1) = substr(synalog_a, i, 1)))), j -> (CASE WHEN j IS NULL THEN synalog_s ELSE substr(synalog_s, 1, j - 1) || '1' || substr(synalog_s, j + 1) || substr(synalog_a, i, 1) END))[0])), synalog_s -> (CASE WHEN (length(synalog_s) - length(synalog_b)) = 0 THEN CAST(0 AS DOUBLE) ELSE transform(array((CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / length(synalog_a) + CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / length(synalog_b) + CAST((length(synalog_s) - length(synalog_b)) - size(filter(sequence(1, length(synalog_b)), j -> substr(synalog_s, j, 1) = '1' AND substr(synalog_b, j, 1) <> substr(synalog_s, length(synalog_b) + j - length(replace(substr(synalog_s, 1, j), '1', '')), 1))) div 2 AS DOUBLE) / (length(synalog_s) - length(synalog_b))) / 3), synalog_j -> (CASE WHEN synalog_j > 0.7 THEN synalog_j + (CASE WHEN least(length(synalog_a), length(synalog_b)) >= 1 AND substr(synalog_a, 1, 1) = substr(synalog_b, 1, 1) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 2 AND substr(synalog_a, 1, 2) = substr(synalog_b, 1, 2) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 3 AND substr(synalog_a, 1, 3) = substr(synalog_b, 1, 3) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 4 AND substr(synalog_a, 1, 4) = substr(synalog_b, 1, 4) THEN 1 ELSE 0 END) * (1 - synalog_j) / 10 ELSE synalog_j END))[0] END))[0] END))[0])[0] > 0.8E0) ORDER BY k NULLS LAST;
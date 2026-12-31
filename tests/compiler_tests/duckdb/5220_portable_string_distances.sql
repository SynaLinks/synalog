-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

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
  (list_transform([[P.a, P.b]], lambda synalog_t: list_transform([synalog_t[1]], lambda synalog_a: list_transform([synalog_t[2]], lambda synalog_b: CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL ELSE list_reduce(list_transform(range(1, length(synalog_a) + 1), lambda i: [i]), lambda synalog_p, synalog_i: list_transform([synalog_i[1]], lambda i: list_reduce(list_transform(range(1, length(synalog_b) + 1), lambda j: [j]), lambda synalog_c, synalog_j: list_transform([synalog_j[1]], lambda j: list_append(synalog_c, least(synalog_p[j + 1] + 1, synalog_c[j] + 1, synalog_p[j] + CASE WHEN substr(synalog_a, i, 1) = substr(synalog_b, j, 1) THEN 0 ELSE 1 END)))[1], [i]))[1], range(0, length(synalog_b) + 1))[length(synalog_b) + 1] END)[1])[1])[1] <= 1) AND
  (list_transform([[P.a, P.b]], lambda synalog_t: list_transform([synalog_t[1]], lambda synalog_a: list_transform([synalog_t[2]], lambda synalog_b: CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN length(synalog_a) = 0 AND length(synalog_b) = 0 THEN CAST(1 AS DOUBLE) WHEN length(synalog_a) = 0 OR length(synalog_b) = 0 THEN CAST(0 AS DOUBLE) ELSE list_transform([list_reduce(list_transform(range(1, length(synalog_a) + 1), lambda i: CAST(i AS VARCHAR)), lambda synalog_s, synalog_i: list_transform([CAST(synalog_i AS BIGINT)], lambda i: list_transform([list_min(list_filter(range(1, length(synalog_b) + 1), lambda j: abs(i - j) <= greatest(greatest(length(synalog_a), length(synalog_b)) // 2 - 1, 0) AND substr(synalog_s, j, 1) = '0' AND substr(synalog_b, j, 1) = substr(synalog_a, i, 1)))], lambda j: CASE WHEN j IS NULL THEN synalog_s ELSE substr(synalog_s, 1, j - 1) || '1' || substr(synalog_s, j + 1) || substr(synalog_a, i, 1) END)[1])[1], repeat('0', length(synalog_b)))], lambda synalog_s: CASE WHEN (length(synalog_s) - length(synalog_b)) = 0 THEN CAST(0 AS DOUBLE) ELSE list_transform([(CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / length(synalog_a) + CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / length(synalog_b) + CAST((length(synalog_s) - length(synalog_b)) - len(list_filter(range(1, length(synalog_b) + 1), lambda j: substr(synalog_s, j, 1) = '1' AND substr(synalog_b, j, 1) <> substr(synalog_s, length(synalog_b) + j - length(replace(substr(synalog_s, 1, j), '1', '')), 1))) // 2 AS DOUBLE) / (length(synalog_s) - length(synalog_b))) / 3], lambda synalog_j: CASE WHEN synalog_j > 0.7 THEN synalog_j + (CASE WHEN least(length(synalog_a), length(synalog_b)) >= 1 AND substr(synalog_a, 1, 1) = substr(synalog_b, 1, 1) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 2 AND substr(synalog_a, 1, 2) = substr(synalog_b, 1, 2) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 3 AND substr(synalog_a, 1, 3) = substr(synalog_b, 1, 3) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 4 AND substr(synalog_a, 1, 4) = substr(synalog_b, 1, 4) THEN 1 ELSE 0 END) * (1 - synalog_j) / 10 ELSE synalog_j END)[1] END)[1] END)[1])[1])[1] > 0.8E0) ORDER BY k;
-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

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
  (arrayElement(arrayMap(synalog_a -> arrayElement(arrayMap(synalog_b -> multiIf(synalog_a IS NULL OR synalog_b IS NULL, NULL, synalog_a = '', lengthUTF8(synalog_b), synalog_b = '', lengthUTF8(synalog_a), editDistanceUTF8(synalog_a, synalog_b)), [P.b]), 1), [P.a]), 1) <= 1) AND
  (arrayElement(arrayMap(synalog_a -> arrayElement(arrayMap(synalog_b -> if(synalog_a IS NULL OR synalog_b IS NULL, NULL, if(toInt64(lengthUTF8(assumeNotNull(synalog_a))) = 0 AND toInt64(lengthUTF8(assumeNotNull(synalog_b))) = 0, CAST(1 AS Float64), if(toInt64(lengthUTF8(assumeNotNull(synalog_a))) = 0 OR toInt64(lengthUTF8(assumeNotNull(synalog_b))) = 0, CAST(0 AS Float64), arrayElement(arrayMap(synalog_s -> if((toInt64(lengthUTF8(synalog_s)) - toInt64(lengthUTF8(assumeNotNull(synalog_b)))) = 0, CAST(0 AS Float64), arrayElement(arrayMap(synalog_j -> if(synalog_j > 0.7, synalog_j + (if(least(toInt64(lengthUTF8(assumeNotNull(synalog_a))), toInt64(lengthUTF8(assumeNotNull(synalog_b)))) >= 1 AND substringUTF8(assumeNotNull(synalog_a), 1, 1) = substringUTF8(assumeNotNull(synalog_b), 1, 1), 1, 0) + if(least(toInt64(lengthUTF8(assumeNotNull(synalog_a))), toInt64(lengthUTF8(assumeNotNull(synalog_b)))) >= 2 AND substringUTF8(assumeNotNull(synalog_a), 1, 2) = substringUTF8(assumeNotNull(synalog_b), 1, 2), 1, 0) + if(least(toInt64(lengthUTF8(assumeNotNull(synalog_a))), toInt64(lengthUTF8(assumeNotNull(synalog_b)))) >= 3 AND substringUTF8(assumeNotNull(synalog_a), 1, 3) = substringUTF8(assumeNotNull(synalog_b), 1, 3), 1, 0) + if(least(toInt64(lengthUTF8(assumeNotNull(synalog_a))), toInt64(lengthUTF8(assumeNotNull(synalog_b)))) >= 4 AND substringUTF8(assumeNotNull(synalog_a), 1, 4) = substringUTF8(assumeNotNull(synalog_b), 1, 4), 1, 0)) * (1 - synalog_j) / 10, synalog_j), [(CAST((toInt64(lengthUTF8(synalog_s)) - toInt64(lengthUTF8(assumeNotNull(synalog_b)))) AS Float64) / toInt64(lengthUTF8(assumeNotNull(synalog_a))) + CAST((toInt64(lengthUTF8(synalog_s)) - toInt64(lengthUTF8(assumeNotNull(synalog_b)))) AS Float64) / toInt64(lengthUTF8(assumeNotNull(synalog_b))) + CAST((toInt64(lengthUTF8(synalog_s)) - toInt64(lengthUTF8(assumeNotNull(synalog_b)))) - intDiv(toInt64(arrayCount(j -> substringUTF8(synalog_s, j, 1) = '1' AND substringUTF8(assumeNotNull(synalog_b), j, 1) != substringUTF8(synalog_s, toInt64(lengthUTF8(assumeNotNull(synalog_b))) + j - toInt64(lengthUTF8(replaceAll(substringUTF8(synalog_s, 1, j), '1', ''))), 1), range(1, toInt64(lengthUTF8(assumeNotNull(synalog_b))) + 1))), 2) AS Float64) / (toInt64(lengthUTF8(synalog_s)) - toInt64(lengthUTF8(assumeNotNull(synalog_b))))) / 3]), 1)), [arrayFold((synalog_s, i) -> arrayElement(arrayMap(j -> if(j = 0, synalog_s, concat(substringUTF8(synalog_s, 1, j - 1), '1', substringUTF8(synalog_s, j + 1), substringUTF8(assumeNotNull(synalog_a), i, 1))), [arrayFirst(j -> abs(i - j) <= greatest(intDiv(greatest(toInt64(lengthUTF8(assumeNotNull(synalog_a))), toInt64(lengthUTF8(assumeNotNull(synalog_b)))), 2) - 1, 0) AND substringUTF8(synalog_s, j, 1) = '0' AND substringUTF8(assumeNotNull(synalog_b), j, 1) = substringUTF8(assumeNotNull(synalog_a), i, 1), range(1, toInt64(lengthUTF8(assumeNotNull(synalog_b))) + 1))]), 1), range(1, toInt64(lengthUTF8(assumeNotNull(synalog_a))) + 1), repeat('0', toUInt64(toInt64(lengthUTF8(assumeNotNull(synalog_b))))))]), 1)))), [P.b]), 1), [P.a]), 1) > 0.8) ORDER BY k;
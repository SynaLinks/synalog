-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET allow_experimental_nullable_tuple_type = 1;
SET transform_null_in = 1;
SET allow_suspicious_types_in_group_by = 1;
SET allow_suspicious_types_in_order_by = 1;

WITH t_0_V AS (SELECT * FROM (
  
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
  V.id AS id,
  arrayElement(arrayMap((synalog_o0) -> ((((synalog_o0) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((synalog_o0) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((synalog_o0) + (1)) * toInt8(1)) - ((toFloat64(synalog_o0)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */), [if(3 = 0, NULL, toInt64(intDiv(((((arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8(V.d, 6, 2)]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8(V.d, 6, 2)]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8(V.d, 6, 2)]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8(V.d, 6, 2)]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */), if(3 = 0, 1, 3))))]), 1) AS q
FROM
  t_0_V AS V ORDER BY id;
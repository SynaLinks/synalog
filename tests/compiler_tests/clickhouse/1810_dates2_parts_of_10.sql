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

WITH t_0_Event AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      '2025-12-30 23:15:00' AS "at",
      'login' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      2 AS id,
      '2026-01-02 08:05:30' AS "at",
      'buy' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      3 AS id,
      '2026-01-15 12:00:00' AS "at",
      'login' AS kind,
      'ben' AS "user"
   UNION ALL
  
    SELECT
      4 AS id,
      '2026-02-01 00:00:01' AS "at",
      'buy' AS kind,
      'ben' AS "user"
   UNION ALL
  
    SELECT
      5 AS id,
      '2026-02-14 18:45:10' AS "at",
      'buy' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      6 AS id,
      '2026-02-28 23:59:59' AS "at",
      'login' AS kind,
      'cy' AS "user"
   UNION ALL
  
    SELECT
      7 AS id,
      '2026-03-01 06:30:00' AS "at",
      'buy' AS kind,
      'cy' AS "user"
   UNION ALL
  
    SELECT
      8 AS id,
      '2026-03-15 14:20:00' AS "at",
      'refund' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      9 AS id,
      '2026-03-31 09:00:00' AS "at",
      'login' AS kind,
      'ben' AS "user"
   UNION ALL
  
    SELECT
      10 AS id,
      '2026-04-01 10:10:10' AS "at",
      'buy' AS kind,
      'ben' AS "user"
  
) AS UNUSED_TABLE_NAME  )
SELECT
  arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8(Event."at", 1, 4)]), 1) AS y,
  arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8(Event."at", 6, 2)]), 1) AS m,
  arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8(Event."at", 9, 2)]), 1) AS d,
  arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8(Event."at", 12, 2)]), 1) AS h,
  arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8(Event."at", 15, 2)]), 1) AS mi
FROM
  t_0_Event AS Event
WHERE
  (Event.id = 10);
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

SELECT
  (CASE WHEN arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), ['1']), 1) < 0 OR arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), ['1']), 1) >= length([10, 20, 30]) THEN NULL ELSE arrayElement([10, 20, 30], toInt64(arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), ['1']), 1)) + 1) END) AS e,
  (CASE WHEN CAST(sign(1.0) * floor(abs(1.0) + 0.5) AS Nullable(Int64)) < 0 OR CAST(sign(1.0) * floor(abs(1.0) + 0.5) AS Nullable(Int64)) >= length(['a', 'b']) THEN NULL ELSE arrayElement(['a', 'b'], toInt64(CAST(sign(1.0) * floor(abs(1.0) + 0.5) AS Nullable(Int64))) + 1) END) AS f,
  (CASE WHEN CAST(5 AS Nullable(Int64)) < 0 OR CAST(5 AS Nullable(Int64)) >= length([1]) THEN NULL ELSE arrayElement([1], toInt64(CAST(5 AS Nullable(Int64))) + 1) END) AS g;
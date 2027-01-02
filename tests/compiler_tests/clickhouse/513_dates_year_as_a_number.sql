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
  ((((arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8('2024-06-01', 1, 4)]), 1)) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8('2024-06-01', 1, 4)]), 1)) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8('2024-06-01', 1, 4)]), 1)) + (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)') + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toDecimal256OrNull(trim(synalog_v), 18)]), 1), [substringUTF8('2024-06-01', 1, 4)]), 1))) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS y;
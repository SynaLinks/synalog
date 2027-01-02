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
  CAST(sign(arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> synalog_n + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toFloat64OrNull(trim(synalog_v))]), 1), ['8']), 1)) * floor(abs(arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> synalog_n + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [toFloat64OrNull(trim(synalog_v))]), 1), ['8']), 1)) + 0.5) AS Nullable(Int64)) AS v;
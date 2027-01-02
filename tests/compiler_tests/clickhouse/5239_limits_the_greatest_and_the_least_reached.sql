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
  ((((CAST(toInt64(9223372036854775806) AS Nullable(Int64))) + (CAST(1 AS Nullable(Int64)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((CAST(toInt64(9223372036854775806) AS Nullable(Int64))) + (CAST(1 AS Nullable(Int64)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((CAST(toInt64(9223372036854775806) AS Nullable(Int64))) + (CAST(1 AS Nullable(Int64)))) * toInt8(1)) - ((toFloat64(CAST(toInt64(9223372036854775806) AS Nullable(Int64)))) + (toFloat64(CAST(1 AS Nullable(Int64)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sum,
  ((((- (CAST(toInt64(9223372036854775806) AS Nullable(Int64)))) - (CAST(1 AS Nullable(Int64)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((- (CAST(toInt64(9223372036854775806) AS Nullable(Int64)))) - (CAST(1 AS Nullable(Int64)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((- (CAST(toInt64(9223372036854775806) AS Nullable(Int64)))) - (CAST(1 AS Nullable(Int64)))) * toInt8(1)) - ((- (toFloat64(CAST(toInt64(9223372036854775806) AS Nullable(Int64))))) - (toFloat64(CAST(1 AS Nullable(Int64)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS difference,
  ((((CAST(toInt64(1317624576693539401) AS Nullable(Int64))) * (CAST(7 AS Nullable(Int64)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((CAST(toInt64(1317624576693539401) AS Nullable(Int64))) * (CAST(7 AS Nullable(Int64)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((CAST(toInt64(1317624576693539401) AS Nullable(Int64))) * (CAST(7 AS Nullable(Int64)))) * toInt8(1)) - ((toFloat64(CAST(toInt64(1317624576693539401) AS Nullable(Int64)))) * (toFloat64(CAST(7 AS Nullable(Int64)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS product;
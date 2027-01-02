-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

SELECT
  toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', ''))))) AS n,
  (CASE WHEN 0 < 0 OR 0 >= length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))) THEN NULL ELSE arrayElement(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', ''))), toInt64(0) + 1) END) AS first,
  (CASE WHEN ((((toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) < 0 OR ((((toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))) THEN NULL ELSE arrayElement(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', ''))), toInt64(((((toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull('a, b, c'), [], splitByString(', ', ifNull('a, b, c', ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) + 1) END) AS last;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

SELECT
  toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', ''))))) AS n,
  (CASE WHEN 0 < 0 OR 0 >= length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))) THEN NULL ELSE arrayElement(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', ''))), toInt64(0) + 1) END) AS first,
  (CASE WHEN ((((toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) < 0 OR ((((toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))) THEN NULL ELSE arrayElement(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', ''))), toInt64(((((toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull('one--two'), [], splitByString('--', ifNull('one--two', ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) + 1) END) AS last;
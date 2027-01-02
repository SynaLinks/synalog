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
  CASE WHEN (250 >= 100) THEN (((((5) * (50)) * (0.9)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((5) * (50)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((5) * (50)) * toInt8(1)) - ((toFloat64(5)) * (toFloat64(50)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE toFloat64(250) END AS t;
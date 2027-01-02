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
  ((((2) * (x_4)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((2) * (x_4)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((2) * (x_4)) * toInt8(1)) - ((toFloat64(2)) * (toFloat64(x_4)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS y
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN [1, 2, 3] AS x_4
WHERE
  (((((2) * (x_4)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((2) * (x_4)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((2) * (x_4)) * toInt8(1)) - ((toFloat64(2)) * (toFloat64(x_4)))) > 4.6e18, 0), 'integer overflow') /* overflow */) > 4);
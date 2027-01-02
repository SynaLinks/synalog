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
  x_15 AS x,
  ((((x_15) + (5)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_15) + (5)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_15) + (5)) * toInt8(1)) - ((toFloat64(x_15)) + (toFloat64(5)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS plus,
  ((((x_15) - (3)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_15) - (3)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_15) - (3)) * toInt8(1)) - ((toFloat64(x_15)) - (toFloat64(3)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sub,
  ((((x_15) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_15) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_15) * (2)) * toInt8(1)) - ((toFloat64(x_15)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS mul
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN arrayMap(x -> toInt64(x), range(toUInt64(greatest(10, 0)))) AS x_15
WHERE
  (x_15 > 0) ORDER BY x;
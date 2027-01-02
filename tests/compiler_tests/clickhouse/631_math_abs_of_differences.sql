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
  x_5 AS a,
  x_7 AS b,
  (((abs(((((x_5) - (x_7)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_5) - (x_7)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_5) - (x_7)) * toInt8(1)) - ((toFloat64(x_5)) - (toFloat64(x_7)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((abs(((((x_5) - (x_7)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_5) - (x_7)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_5) - (x_7)) * toInt8(1)) - ((toFloat64(x_5)) - (toFloat64(x_7)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((abs(((((x_5) - (x_7)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_5) - (x_7)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_5) - (x_7)) * toInt8(1)) - ((toFloat64(x_5)) - (toFloat64(x_7)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (abs(toFloat64(((((x_5) - (x_7)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_5) - (x_7)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_5) - (x_7)) * toInt8(1)) - ((toFloat64(x_5)) - (toFloat64(x_7)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS d
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN [1, 4] AS x_5
  ARRAY JOIN [1, 4] AS x_7
WHERE
  (x_5 != x_7) ORDER BY a;
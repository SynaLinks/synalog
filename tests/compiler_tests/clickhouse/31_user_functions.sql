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
  x_11 AS x,
  ((((x_11) * (x_11)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((x_11) * (x_11)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((x_11) * (x_11)) * toInt8(1)) - ((toFloat64(x_11)) * (toFloat64(x_11)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS sq
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN arrayMap(x -> toInt64(x), range(toUInt64(greatest(5, 0)))) AS x_11 ORDER BY x;
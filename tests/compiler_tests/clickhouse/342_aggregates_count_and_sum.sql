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
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n,
  (((SUM(x_2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(x_2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(x_2)) * toInt8(1)) - (SUM(toFloat64(x_2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t,
  MIN(x_2) AS lo,
  MAX(x_2) AS hi,
  AVG(x_2) AS a
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN [1, 2, 3] AS x_2;
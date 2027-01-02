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
  CAST(sign((toFloat64(5) / NULLIF(2, 0))) * floor(abs((toFloat64(5) / NULLIF(2, 0))) + 0.5) AS Nullable(Int64)) AS a,
  CAST(sign(- (toFloat64(5) / NULLIF(2, 0))) * floor(abs(- (toFloat64(5) / NULLIF(2, 0))) + 0.5) AS Nullable(Int64)) AS b,
  CAST(sign(3.7) * floor(abs(3.7) + 0.5) AS Nullable(Int64)) AS c,
  CAST(sign((toFloat64(9) / NULLIF(4, 0))) * floor(abs((toFloat64(9) / NULLIF(4, 0))) + 0.5) AS Nullable(Int64)) AS d;
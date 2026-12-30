-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

SELECT
  x_3 AS x
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN [0, 1] AS x_3
WHERE
  (tuple(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))) IS NULL, tuple(tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a') IS NULL, ifNull(tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a') <> tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a'), 0), ifNull(if(tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a') <> tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a'), NULL, tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a')), 0))) = tuple(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))) IS NULL, tuple(tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a') IS NULL, ifNull(tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a') <> tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a'), 0), ifNull(if(tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a') <> tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a'), NULL, tupleElement(CAST(tuple(x_3) AS Tuple(a Nullable(Float64))), 'a')), 0)))) ORDER BY x;
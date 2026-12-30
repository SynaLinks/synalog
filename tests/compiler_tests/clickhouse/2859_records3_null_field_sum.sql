-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_0_N AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(CAST(tuple('x', 1) AS Tuple(a Nullable(String), b Nullable(Int64))) AS Tuple(a Nullable(String), b Nullable(Float64))) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(CAST(tuple(null, 2) AS Tuple(a Nullable(String), b Nullable(Int64))) AS Tuple(a Nullable(String), b Nullable(Float64))) AS r
   UNION ALL
  
    SELECT
      3 AS k,
      CAST(tuple('z', null) AS Tuple(a Nullable(String), b Nullable(Float64))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (((SUM(tupleElement(N.r, 'b'))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(tupleElement(N.r, 'b'))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(tupleElement(N.r, 'b'))) * toInt8(1)) - (SUM(toFloat64(tupleElement(N.r, 'b'))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_0_N AS N;
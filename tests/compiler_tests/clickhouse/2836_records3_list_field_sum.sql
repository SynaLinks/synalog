-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(CAST(tuple('a', [1, 2, 3]) AS Tuple(name Nullable(String), xs Array(Nullable(Int64)))) AS Tuple(name Nullable(String), xs Array(Nullable(Float64)))) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(CAST(tuple('b', [4]) AS Tuple(name Nullable(String), xs Array(Nullable(Int64)))) AS Tuple(name Nullable(String), xs Array(Nullable(Float64)))) AS r
   UNION ALL
  
    SELECT
      3 AS k,
      CAST(tuple('c', CAST([] AS Array(Nullable(Float64)))) AS Tuple(name Nullable(String), xs Array(Nullable(Float64)))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(S.r, 'name') AS name,
  (((SUM(x_1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(x_1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(x_1)) * toInt8(1)) - (SUM(toFloat64(x_1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_0_S AS S
  ARRAY JOIN tupleElement(S.r, 'xs') AS x_1
GROUP BY 1 ORDER BY name;
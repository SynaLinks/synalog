-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      [1, 2, 3] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST([] AS Array(Nullable(Float64))) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      [7] AS l
   UNION ALL
  
    SELECT
      4 AS k,
      [5, 5, 9, 1] AS l
   UNION ALL
  
    SELECT
      5 AS k,
      CAST([] AS Array(Nullable(Float64))) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  arrayElement(arrayMap(synalog_a -> if(length(synalog_a) = 0, NULL, (((arraySum(synalog_a)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((arraySum(synalog_a)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((arraySum(synalog_a)) * toInt8(1)) - (arraySum(synalog_v -> toFloat64(synalog_v), synalog_a))) > 4.6e18, 0), 'integer overflow') /* overflow */)), [arrayMap(synalog_v -> assumeNotNull(synalog_v), arrayFilter(synalog_v -> synalog_v IS NOT NULL, arrayFlatten(arrayMap(synalog_u0 -> arrayMap(synalog_u1 -> 1, arrayFilter(synalog_u1 -> (((((synalog_u0) + (synalog_u1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((synalog_u0) + (synalog_u1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((synalog_u0) + (synalog_u1)) * toInt8(1)) - ((toFloat64(synalog_u0)) + (toFloat64(synalog_u1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) > 8), [3, 6])), t_0_L.l))))]), 1) AS v
FROM
  t_1_L AS t_0_L ORDER BY k;
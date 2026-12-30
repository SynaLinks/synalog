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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  (CASE WHEN ((((toInt64(length(arrayConcat(t_0_L.l, [1, 2])))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(arrayConcat(t_0_L.l, [1, 2])))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(arrayConcat(t_0_L.l, [1, 2])))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(arrayConcat(t_0_L.l, [1, 2]))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) < 0 OR ((((toInt64(length(arrayConcat(t_0_L.l, [1, 2])))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(arrayConcat(t_0_L.l, [1, 2])))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(arrayConcat(t_0_L.l, [1, 2])))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(arrayConcat(t_0_L.l, [1, 2]))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= length(arrayConcat(t_0_L.l, [1, 2])) THEN NULL ELSE arrayElement(arrayConcat(t_0_L.l, [1, 2]), toInt64(((((toInt64(length(arrayConcat(t_0_L.l, [1, 2])))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(arrayConcat(t_0_L.l, [1, 2])))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(arrayConcat(t_0_L.l, [1, 2])))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(arrayConcat(t_0_L.l, [1, 2]))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) + 1) END) AS v
FROM
  t_1_L AS t_0_L ORDER BY k;
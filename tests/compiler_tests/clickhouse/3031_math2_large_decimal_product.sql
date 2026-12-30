-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      2.5 AS x
   UNION ALL
  
    SELECT
      toFloat64(1000000) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  coalesce(/* NaN */ anyIf((((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1)) - (((toFloat64(t_0_V.x)) * (toFloat64(t_0_V.x))) * (toFloat64(2.5)))) > 4.6e18, 0), 'integer overflow') /* overflow */), (((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1)) - (((toFloat64(t_0_V.x)) * (toFloat64(t_0_V.x))) * (toFloat64(2.5)))) > 4.6e18, 0), 'integer overflow') /* overflow */) <> (((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1)) - (((toFloat64(t_0_V.x)) * (toFloat64(t_0_V.x))) * (toFloat64(2.5)))) > 4.6e18, 0), 'integer overflow') /* overflow */)), MAX((((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((t_0_V.x) * (t_0_V.x)) * (2.5)) * toInt8(1)) - (((toFloat64(t_0_V.x)) * (toFloat64(t_0_V.x))) * (toFloat64(2.5)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) AS v
FROM
  t_1_V AS t_0_V;
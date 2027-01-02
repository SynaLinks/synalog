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

WITH t_1_X AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      17 AS x
   UNION ALL
  
    SELECT
      2 AS k,
      -17 AS x
   UNION ALL
  
    SELECT
      3 AS k,
      4 AS x
   UNION ALL
  
    SELECT
      4 AS k,
      0 AS x
   UNION ALL
  
    SELECT
      5 AS k,
      null AS x
   UNION ALL
  
    SELECT
      6 AS k,
      3000000000 AS x
   UNION ALL
  
    SELECT
      7 AS k,
      -1 AS x
   UNION ALL
  
    SELECT
      8 AS k,
      9 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (((SUM(((((t_0_X.x) * (t_0_X.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_X.x) * (t_0_X.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_X.x) * (t_0_X.x)) * toInt8(1)) - ((toFloat64(t_0_X.x)) * (toFloat64(t_0_X.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(((((t_0_X.x) * (t_0_X.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_X.x) * (t_0_X.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_X.x) * (t_0_X.x)) * toInt8(1)) - ((toFloat64(t_0_X.x)) * (toFloat64(t_0_X.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(((((t_0_X.x) * (t_0_X.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_X.x) * (t_0_X.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_X.x) * (t_0_X.x)) * toInt8(1)) - ((toFloat64(t_0_X.x)) * (toFloat64(t_0_X.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (SUM(toFloat64(((((t_0_X.x) * (t_0_X.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_X.x) * (t_0_X.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_X.x) * (t_0_X.x)) * toInt8(1)) - ((toFloat64(t_0_X.x)) * (toFloat64(t_0_X.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS s
FROM
  t_1_X AS t_0_X;
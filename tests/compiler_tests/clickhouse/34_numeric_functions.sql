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

WITH t_1_Numbers AS (SELECT * FROM (
  
    SELECT
      4 AS x
   UNION ALL
  
    SELECT
      9 AS x
   UNION ALL
  
    SELECT
      16 AS x
   UNION ALL
  
    SELECT
      25 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_Computed AS (SELECT
  Numbers.x AS x,
  SQRT(Numbers.x) AS sqrt_x,
  (((abs((((- ((1) * (Numbers.x))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- ((1) * (Numbers.x))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- ((1) * (Numbers.x))) * toInt8(1)) - (- ((toFloat64(1)) * (toFloat64(Numbers.x))))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((abs((((- ((1) * (Numbers.x))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- ((1) * (Numbers.x))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- ((1) * (Numbers.x))) * toInt8(1)) - (- ((toFloat64(1)) * (toFloat64(Numbers.x))))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((abs((((- ((1) * (Numbers.x))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- ((1) * (Numbers.x))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- ((1) * (Numbers.x))) * toInt8(1)) - (- ((toFloat64(1)) * (toFloat64(Numbers.x))))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (abs(toFloat64((((- ((1) * (Numbers.x))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- ((1) * (Numbers.x))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- ((1) * (Numbers.x))) * toInt8(1)) - (- ((toFloat64(1)) * (toFloat64(Numbers.x))))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS abs_neg,
  ((((Numbers.x) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Numbers.x) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Numbers.x) * (2)) * toInt8(1)) - ((toFloat64(Numbers.x)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS doubled
FROM
  t_1_Numbers AS Numbers)
SELECT
  Computed.x AS x,
  Computed.sqrt_x AS sqrt_x,
  Computed.abs_neg AS abs_neg,
  Computed.doubled AS doubled
FROM
  t_0_Computed AS Computed ORDER BY x;
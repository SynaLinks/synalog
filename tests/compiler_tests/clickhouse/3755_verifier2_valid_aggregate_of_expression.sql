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

WITH t_0_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (((SUM(((((E.a) * (E.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((E.a) * (E.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((E.a) * (E.b)) * toInt8(1)) - ((toFloat64(E.a)) * (toFloat64(E.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(((((E.a) * (E.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((E.a) * (E.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((E.a) * (E.b)) * toInt8(1)) - ((toFloat64(E.a)) * (toFloat64(E.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(((((E.a) * (E.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((E.a) * (E.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((E.a) * (E.b)) * toInt8(1)) - ((toFloat64(E.a)) * (toFloat64(E.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (SUM(toFloat64(((((E.a) * (E.b)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((E.a) * (E.b)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((E.a) * (E.b)) * toInt8(1)) - ((toFloat64(E.a)) * (toFloat64(E.b)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_0_E AS E;
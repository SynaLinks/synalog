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

WITH t_0_Raw AS (SELECT * FROM (
  
    SELECT
      1 AS v
   UNION ALL
  
    SELECT
      2 AS v
   UNION ALL
  
    SELECT
      3 AS v
   UNION ALL
  
    SELECT
      4 AS v
   UNION ALL
  
    SELECT
      5 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Raw.v AS v,
  ((((Raw.v) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Raw.v) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Raw.v) * (2)) * toInt8(1)) - ((toFloat64(Raw.v)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS doubled,
  (((((Raw.v) * (2)) + (10)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Raw.v) * (2)) + (10)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Raw.v) * (2)) + (10)) * toInt8(1)) - (((toFloat64(Raw.v)) * (toFloat64(2))) + (toFloat64(10)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS plus_ten
FROM
  t_0_Raw AS Raw
WHERE
  (Raw.v > 2) ORDER BY v;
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

WITH t_1_N AS (SELECT * FROM (
  
    SELECT
      -7 AS x
   UNION ALL
  
    SELECT
      -2 AS x
   UNION ALL
  
    SELECT
      0 AS x
   UNION ALL
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      12 AS x
   UNION ALL
  
    SELECT
      toInt64(1099511627776) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_N.x AS x,
  (((- (t_0_N.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (t_0_N.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (t_0_N.x)) * toInt8(1)) - (- (toFloat64(t_0_N.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_1_N AS t_0_N ORDER BY x, n;
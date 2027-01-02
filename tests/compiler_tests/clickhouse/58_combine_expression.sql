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

WITH t_0_Sales AS (SELECT * FROM (
  
    SELECT
      'N' AS region,
      10 AS amount
   UNION ALL
  
    SELECT
      'N' AS region,
      20 AS amount
   UNION ALL
  
    SELECT
      'S' AS region,
      30 AS amount
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (SELECT
  (((SUM(Sales.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(Sales.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(Sales.amount)) * toInt8(1)) - (SUM(toFloat64(Sales.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value
FROM
  t_0_Sales AS Sales) AS total ORDER BY total;
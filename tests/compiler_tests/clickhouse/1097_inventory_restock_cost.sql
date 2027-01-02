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

WITH t_1_Stock AS (SELECT * FROM (
  
    SELECT
      'north' AS warehouse,
      'bolt' AS item,
      120 AS qty
   UNION ALL
  
    SELECT
      'north' AS warehouse,
      'nut' AS item,
      40 AS qty
   UNION ALL
  
    SELECT
      'north' AS warehouse,
      'gear' AS item,
      5 AS qty
   UNION ALL
  
    SELECT
      'south' AS warehouse,
      'bolt' AS item,
      30 AS qty
   UNION ALL
  
    SELECT
      'south' AS warehouse,
      'gear' AS item,
      12 AS qty
   UNION ALL
  
    SELECT
      'south' AS warehouse,
      'belt' AS item,
      7 AS qty
   UNION ALL
  
    SELECT
      'east' AS warehouse,
      'nut' AS item,
      15 AS qty
   UNION ALL
  
    SELECT
      'east' AS warehouse,
      'belt' AS item,
      2 AS qty
   UNION ALL
  
    SELECT
      'east' AS warehouse,
      'chain' AS item,
      9 AS qty
  
) AS UNUSED_TABLE_NAME  ),
t_0_Total AS (SELECT
  Stock.item AS item,
  (((SUM(Stock.qty)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(Stock.qty)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(Stock.qty)) * toInt8(1)) - (SUM(toFloat64(Stock.qty)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_1_Stock AS Stock
GROUP BY 1),
t_2_Reorder AS (SELECT * FROM (
  
    SELECT
      'bolt' AS item,
      100 AS level
   UNION ALL
  
    SELECT
      'nut' AS item,
      60 AS level
   UNION ALL
  
    SELECT
      'gear' AS item,
      10 AS level
   UNION ALL
  
    SELECT
      'belt' AS item,
      10 AS level
   UNION ALL
  
    SELECT
      'chain' AS item,
      5 AS level
  
) AS UNUSED_TABLE_NAME  ),
t_3_Price AS (SELECT * FROM (
  
    SELECT
      'bolt' AS item,
      2 AS cents
   UNION ALL
  
    SELECT
      'nut' AS item,
      1 AS cents
   UNION ALL
  
    SELECT
      'gear' AS item,
      25 AS cents
   UNION ALL
  
    SELECT
      'belt' AS item,
      14 AS cents
   UNION ALL
  
    SELECT
      'chain' AS item,
      30 AS cents
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (((SUM((((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1)) - (((toFloat64(Reorder.level)) - (toFloat64(Total.n))) * (toFloat64(Price.cents)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM((((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1)) - (((toFloat64(Reorder.level)) - (toFloat64(Total.n))) * (toFloat64(Price.cents)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM((((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1)) - (((toFloat64(Reorder.level)) - (toFloat64(Total.n))) * (toFloat64(Price.cents)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (SUM(toFloat64((((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Reorder.level) - (Total.n)) * (Price.cents)) * toInt8(1)) - (((toFloat64(Reorder.level)) - (toFloat64(Total.n))) * (toFloat64(Price.cents)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS c
FROM
  t_0_Total AS Total, t_2_Reorder AS Reorder, t_3_Price AS Price
WHERE
  (Total.n < Reorder.level) AND
  (Reorder.item = Total.item) AND
  (Price.item = Total.item);
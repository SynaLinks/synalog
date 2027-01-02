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

WITH t_0_Shop_Product AS (SELECT * FROM (
  
    SELECT
      'a1' AS sku,
      'pen' AS name,
      2 AS price
   UNION ALL
  
    SELECT
      'a2' AS sku,
      'pad' AS name,
      5 AS price
   UNION ALL
  
    SELECT
      'b1' AS sku,
      'lamp' AS name,
      30 AS price
   UNION ALL
  
    SELECT
      'b2' AS sku,
      'desk' AS name,
      120 AS price
   UNION ALL
  
    SELECT
      'c1' AS sku,
      'mug' AS name,
      8 AS price
  
) AS UNUSED_TABLE_NAME  ),
t_1_Shop_Stock AS (SELECT * FROM (
  
    SELECT
      'a1' AS sku,
      100 AS qty
   UNION ALL
  
    SELECT
      'a2' AS sku,
      40 AS qty
   UNION ALL
  
    SELECT
      'b1' AS sku,
      3 AS qty
   UNION ALL
  
    SELECT
      'c1' AS sku,
      0 AS qty
  
) AS UNUSED_TABLE_NAME  )
SELECT
  substringUTF8(Shop_Product.sku, 1, 1) AS letter,
  (((SUM(((((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1)) - ((toFloat64(Shop_Product.price)) * (toFloat64(Shop_Stock.qty)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(((((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1)) - ((toFloat64(Shop_Product.price)) * (toFloat64(Shop_Stock.qty)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(((((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1)) - ((toFloat64(Shop_Product.price)) * (toFloat64(Shop_Stock.qty)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (SUM(toFloat64(((((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Shop_Product.price) * (Shop_Stock.qty)) * toInt8(1)) - ((toFloat64(Shop_Product.price)) * (toFloat64(Shop_Stock.qty)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_0_Shop_Product AS Shop_Product, t_1_Shop_Stock AS Shop_Stock
WHERE
  (Shop_Stock.sku = Shop_Product.sku)
GROUP BY 1 ORDER BY letter, t;
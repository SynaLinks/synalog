-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Shop_Product AS (SELECT * FROM (
  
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
t_2_Shop_Stock AS (SELECT * FROM (
  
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
  Shop_Product.name AS name,
  (CASE WHEN TYPEOF((t_0_Shop_Product.price) * (Shop_Stock.qty)) = 'real' AND TYPEOF(t_0_Shop_Product.price) = 'integer' AND TYPEOF(Shop_Stock.qty) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_Shop_Product.price) * (Shop_Stock.qty) END) AS value
FROM
  t_1_Shop_Product AS Shop_Product, t_1_Shop_Product AS t_0_Shop_Product, t_2_Shop_Stock AS Shop_Stock
WHERE
  (Shop_Stock.sku = t_0_Shop_Product.sku) AND
  (Shop_Product.sku = t_0_Shop_Product.sku) ORDER BY name NULLS LAST, value NULLS LAST;
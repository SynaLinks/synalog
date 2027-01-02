-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Shop_Product AS (SELECT * FROM VALUES
  ("a1", "pen", 2),
  ("a2", "pad", 5),
  ("b1", "lamp", 30),
  ("b2", "desk", 120),
  ("c1", "mug", 8)
AS UNUSED_TABLE_NAME(sku, name, price))
SELECT
  Shop_Product.sku AS sku,
  Shop_Product.price AS price
FROM
  t_0_Shop_Product AS Shop_Product ORDER BY price desc LIMIT 1;
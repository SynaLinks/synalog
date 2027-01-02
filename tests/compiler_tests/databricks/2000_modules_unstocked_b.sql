-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Shop_Product AS (SELECT * FROM VALUES
  ("a1", "pen", 2),
  ("a2", "pad", 5),
  ("b1", "lamp", 30),
  ("b2", "desk", 120),
  ("c1", "mug", 8)
AS UNUSED_TABLE_NAME(sku, name, price)),
t_1_Shop_Stock AS (SELECT * FROM VALUES
  ("a1", 100),
  ("a2", 40),
  ("b1", 3),
  ("c1", 0)
AS UNUSED_TABLE_NAME(sku, qty))
SELECT
  synalog_computed.synalog_v0 AS sku
FROM
  (WITH synalog_read0 AS (
    SELECT
      Shop_Product.sku AS synalog_v0
    FROM
      t_0_Shop_Product AS Shop_Product
    WHERE
      (SUBSTR(Shop_Product.sku, 1, 1) = "b")
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_Shop_Stock AS Shop_Stock
    WHERE
      (Shop_Stock.sku = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);
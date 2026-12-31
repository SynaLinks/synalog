-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Order AS (SELECT * FROM VALUES
  (1, "ann", "tea", 3, "paid"),
  (2, "bob", "cake", 1, "paid"),
  (3, "ann", "cake", 2, "refunded"),
  (4, "cy", "tea", 5, "paid"),
  (5, "dee", "coffee", 2, "pending"),
  (6, "bob", "tea", 1, "paid"),
  (7, "cy", "coffee", 4, "paid"),
  (8, "ann", "coffee", 1, "pending"),
  (9, "eve", "cake", 6, "paid"),
  (10, "eve", "tea", 2, "refunded")
AS UNUSED_TABLE_NAME(id, who, item, n, state)),
t_3_Price AS (SELECT * FROM VALUES
  ("tea", 4),
  ("cake", 9),
  ("coffee", 6)
AS UNUSED_TABLE_NAME(item, p)),
t_0_Spend AS (SELECT
  t_1_Order.who AS who,
  SUM(((t_1_Order.n) * (Price.p))) AS total
FROM
  t_2_Order AS t_1_Order, t_3_Price AS Price
WHERE
  (t_1_Order.state = "paid") AND
  (Price.item = t_1_Order.item)
GROUP BY 1),
t_4_Ref AS (SELECT
  t_5_Order.who AS who
FROM
  t_2_Order AS t_5_Order
WHERE
  (t_5_Order.state = "refunded")
GROUP BY 1),
t_6_Pen AS (SELECT
  t_7_Order.who AS who
FROM
  t_2_Order AS t_7_Order
WHERE
  (t_7_Order.state = "pending")
GROUP BY 1)
SELECT
  Spend.who AS who
FROM
  t_0_Spend AS Spend
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    t_4_Ref AS Ref
  WHERE
    (Ref.who = Spend.who)) IS NULL) AND
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    t_6_Pen AS Pen
  WHERE
    (Pen.who = Spend.who)) IS NULL) ORDER BY who NULLS LAST;
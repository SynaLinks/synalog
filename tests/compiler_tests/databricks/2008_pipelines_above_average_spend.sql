-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.Spend;
CREATE TABLE synalog_home.Spend AS WITH t_1_Order AS (SELECT * FROM VALUES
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
t_2_Price AS (SELECT * FROM VALUES
  ("tea", 4),
  ("cake", 9),
  ("coffee", 6)
AS UNUSED_TABLE_NAME(item, p))
SELECT
  t_0_Order.who AS who,
  SUM(((t_0_Order.n) * (Price.p))) AS total
FROM
  t_1_Order AS t_0_Order, t_2_Price AS Price
WHERE
  (t_0_Order.state = "paid") AND
  (Price.item = t_0_Order.item)
GROUP BY 1;

-- Interacting with table synalog_home.Spend

WITH t_1_A AS (SELECT
  AVG(CAST(t_2_Spend.total AS DOUBLE)) AS a
FROM
  synalog_home.Spend AS t_2_Spend
HAVING COUNT(*) >= 0)
SELECT
  Spend.who AS who
FROM
  synalog_home.Spend AS Spend, t_1_A AS t_0_A
WHERE
  (Spend.total > t_0_A.a) ORDER BY who NULLS LAST;
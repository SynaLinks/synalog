-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Sale AS (SELECT * FROM VALUES
  (1, "north", "tea", 120),
  (2, "north", "cake", 40),
  (3, "south", "tea", 75),
  (4, "south", "coffee", 210),
  (5, "east", "cake", 55),
  (6, "east", "tea", 130),
  (7, "north", "coffee", 95),
  (8, "south", "cake", 20)
AS UNUSED_TABLE_NAME(id, region, product, amount))
SELECT
  Sale.id AS id
FROM
  t_2_Sale AS t_0_Sale, t_2_Sale AS t_1_Sale, t_2_Sale AS Sale
WHERE
  (Sale.amount < 60) AND
  (t_1_Sale.id = t_0_Sale.id) AND
  (Sale.id = t_0_Sale.id) AND
  (t_0_Sale.region = "south") AND
  (t_1_Sale.product = "cake") ORDER BY id NULLS LAST;
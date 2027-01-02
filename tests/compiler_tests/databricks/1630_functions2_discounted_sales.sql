-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Sale AS (SELECT * FROM VALUES
  (1, "north", "tea", 4, 30),
  (2, "north", "coffee", 2, 50),
  (3, "south", "tea", 6, 30),
  (4, "south", "cake", 1, 80),
  (5, "east", "coffee", 5, 50),
  (6, "east", "tea", 2, 30),
  (7, "north", "cake", 3, 80),
  (8, "west", "coffee", 4, 50),
  (9, "south", "coffee", 3, 50),
  (10, "east", "cake", 3, 80)
AS UNUSED_TABLE_NAME(id, region, item, qty, price))
SELECT
  Sale.id AS id,
  CASE WHEN (((Sale.qty) * (Sale.price)) >= 100) THEN ((((Sale.qty) * (Sale.price))) * (0.9E0)) ELSE ((Sale.qty) * (Sale.price)) END AS t
FROM
  t_0_Sale AS Sale ORDER BY id NULLS LAST, t NULLS LAST;
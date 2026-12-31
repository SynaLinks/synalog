-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Sale AS (SELECT * FROM VALUES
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
  t_1_Sale AS Sale, t_1_Sale AS t_0_Sale
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    t_1_Sale AS t_2_Sale
  WHERE
    (t_2_Sale.region = "north") AND
    (Sale.id = t_2_Sale.id)) IS NULL) AND
  (t_0_Sale.amount > 100) AND
  (t_0_Sale.id = Sale.id) AND
  (Sale.product = "tea") ORDER BY id NULLS LAST;
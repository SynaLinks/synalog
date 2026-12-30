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
AS UNUSED_TABLE_NAME(id, region, product, amount)),
t_0_Tt AS (SELECT
  SUM(Sale.amount) AS t
FROM
  t_1_Sale AS Sale
WHERE
  (Sale.product = "tea")
HAVING COUNT(*) >= 0),
t_2_Tc AS (SELECT
  SUM(t_3_Sale.amount) AS t
FROM
  t_1_Sale AS t_3_Sale
WHERE
  (t_3_Sale.product = "cake")
HAVING COUNT(*) >= 0)
SELECT
  Tt.t AS tea,
  Tc.t AS cake
FROM
  t_0_Tt AS Tt, t_2_Tc AS Tc;
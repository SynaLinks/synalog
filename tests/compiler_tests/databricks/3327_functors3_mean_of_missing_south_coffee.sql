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
  AVG(CAST(synalog_computed.synalog_v1 AS DOUBLE)) AS m
FROM
  (WITH synalog_read0 AS (
    SELECT
      Sale.id AS synalog_v0,
      Sale.amount AS synalog_v1
    FROM
      t_1_Sale AS t_0_Sale, t_1_Sale AS Sale
    WHERE
      (t_0_Sale.region = "south") AND
      (Sale.id = t_0_Sale.id)
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_Sale AS t_2_Sale
    WHERE
      (t_2_Sale.product = "coffee") AND
      (synalog_outer.synalog_k0 = t_2_Sale.id)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
HAVING COUNT(*) >= 0;
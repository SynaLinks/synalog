-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_4_I AS (SELECT * FROM VALUES
  (1, "ann", "pen", 2.5E0, 3, 1),
  (1, "ann", "ink", 7.0E0, 1, 2),
  (2, "ann", "pad", 4.0E0, 2, 1),
  (3, "bob", "pen", 2.5E0, 10, 1),
  (3, "bob", "cap", 1.25E0, 4, 2),
  (3, "bob", "ink", 7.0E0, 2, 3),
  (4, "cid", "pad", 4.0E0, 1, 1),
  (5, "cid", "pen", 2.5E0, 1, 1),
  (5, "cid", "pen", 2.5E0, 2, 2)
AS UNUSED_TABLE_NAME(`order`, customer, item, price, qty, pos)),
t_1_L AS (SELECT
  I.`order` AS `order`,
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(ARRAY_SORT(COLLECT_LIST(STRUCT(I.pos IS NULL AS missing, I.pos AS arg, I.item AS value))), s -> s.value) END) AS l
FROM
  t_4_I AS I
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS `order`
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_L.`order` AS synalog_v0
    FROM
      t_1_L AS t_0_L
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_L AS t_5_L, LATERAL (SELECT explode(t_5_L.l) AS x_20) AS pushkin
    WHERE
      ("ink" = x_20) AND
      (synalog_outer.synalog_k0 = t_5_L.`order`)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY `order` NULLS LAST;
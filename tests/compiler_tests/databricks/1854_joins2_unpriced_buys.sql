-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Event AS (SELECT * FROM VALUES
  (1, "2025-12-30 23:15:00", "login", "ana"),
  (2, "2026-01-02 08:05:30", "buy", "ana"),
  (3, "2026-01-15 12:00:00", "login", "ben"),
  (4, "2026-02-01 00:00:01", "buy", "ben"),
  (5, "2026-02-14 18:45:10", "buy", "ana"),
  (6, "2026-02-28 23:59:59", "login", "cy"),
  (7, "2026-03-01 06:30:00", "buy", "cy"),
  (8, "2026-03-15 14:20:00", "refund", "ana"),
  (9, "2026-03-31 09:00:00", "login", "ben"),
  (10, "2026-04-01 10:10:10", "buy", "ben")
AS UNUSED_TABLE_NAME(id, `at`, kind, `user`)),
t_2_Price AS (SELECT * FROM VALUES
  ("ana", "2026-01", 10),
  ("ana", "2026-02", 12),
  ("ben", "2026-01", 7),
  ("ben", "2026-02", 9),
  ("ben", "2026-04", 8),
  ("cy", "2026-03", 20)
AS UNUSED_TABLE_NAME(`user`, month, amount)),
t_1_Priced AS (SELECT
  Price.`user` AS `user`,
  Price.month AS month
FROM
  t_2_Price AS Price
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Event.id AS synalog_v0,
      Event.`at` AS synalog_v1,
      Event.`user` AS synalog_v2
    FROM
      t_0_Event AS Event
    WHERE
      (Event.kind = "buy")
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k1 AS synalog_k1,
      synalog_outer.synalog_k2 AS synalog_k2
    FROM
      (SELECT DISTINCT synalog_v1 AS synalog_k1, synalog_v2 AS synalog_k2 FROM synalog_read0) AS synalog_outer, t_1_Priced AS Priced
    WHERE
      (Priced.`user` = synalog_outer.synalog_k2) AND
      (Priced.month = SUBSTR(synalog_outer.synalog_k1, 1, 7))
    GROUP BY synalog_outer.synalog_k1, synalog_outer.synalog_k2
  ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1 AND synalog_s0.synalog_k2 IS NOT DISTINCT FROM synalog_read0.synalog_v2) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Users AS (SELECT * FROM VALUES
  (1, "Alice", "admin"),
  (2, "Bob", "user"),
  (3, "Charlie", "user"),
  (4, "Diana", "guest")
AS UNUSED_TABLE_NAME(col0, col1, col2)),
t_1_Orders AS (SELECT * FROM VALUES
  (1, 100),
  (1, 200),
  (2, 50)
AS UNUSED_TABLE_NAME(col0, col1))
SELECT
  synalog_computed.synalog_v0 AS id,
  synalog_computed.synalog_v1 AS name
FROM
  (WITH synalog_read0 AS (
    SELECT
      Users.col0 AS synalog_v0,
      Users.col1 AS synalog_v1
    FROM
      t_0_Users AS Users
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_Orders AS Orders
    WHERE
      (Orders.col0 = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY id NULLS LAST;
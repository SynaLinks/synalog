-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_G AS (SELECT * FROM VALUES
  ("a"),
  ("b"),
  ("c")
AS UNUSED_TABLE_NAME(g)),
t_2_E AS (SELECT * FROM VALUES
  (1, "a", 10),
  (2, "a", 20),
  (3, "b", null),
  (4, null, 5)
AS UNUSED_TABLE_NAME(id, g, v))
SELECT
  synalog_computed.synalog_v0 AS g,
  COALESCE(synalog_computed.synalog_c0, 0) AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_G.g AS synalog_v0
    FROM
      t_1_G AS t_0_G
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      SUM(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_2_E AS E
    WHERE
      (E.g = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed ORDER BY g NULLS LAST;
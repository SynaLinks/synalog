-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  ("a", 1),
  ("a", 2),
  ("b", 5)
AS UNUSED_TABLE_NAME(g, x))
SELECT
  synalog_computed.synalog_v0 AS g,
  synalog_computed.synalog_v1 AS x,
  synalog_computed.synalog_c0 AS m
FROM
  (WITH synalog_read0 AS (
    SELECT
      V.g AS synalog_v0,
      V.x AS synalog_v1
    FROM
      t_0_V AS V
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MAX(t_1_V.x) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_0_V AS t_1_V
    WHERE
      (t_1_V.g = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed ORDER BY g NULLS LAST, x NULLS LAST;
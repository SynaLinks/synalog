-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_V AS (SELECT * FROM VALUES
  ("a", 1),
  ("a", 2),
  ("b", 4)
AS UNUSED_TABLE_NAME(g, x)),
t_1_G AS (SELECT
  V.g AS g
FROM
  t_2_V AS V
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS g,
  synalog_computed.synalog_c0 AS t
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
      SUM(t_3_V.x) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_2_V AS t_3_V
    WHERE
      (t_3_V.g = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed ORDER BY g NULLS LAST;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_E AS (SELECT * FROM VALUES
  (1, 7),
  (2, 8)
AS UNUSED_TABLE_NAME(a, b)),
t_1_L AS (SELECT * FROM VALUES
  (7),
  (8)
AS UNUSED_TABLE_NAME(b))
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      x_4 AS synalog_v0
    FROM
      LATERAL (SELECT explode(ARRAY(1, 2, 3)) AS x_4) AS pushkin
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_0_E AS E, t_1_L AS L
    WHERE
      (E.a = synalog_outer.synalog_k0) AND
      (L.b = E.b)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY x NULLS LAST;
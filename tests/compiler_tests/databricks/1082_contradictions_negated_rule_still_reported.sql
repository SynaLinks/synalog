-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      x_3 AS synalog_v0
    FROM
      LATERAL (SELECT explode(ARRAY(1, 2)) AS x_3) AS pushkin
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, LATERAL (SELECT explode(ARRAY(1, 2)) AS x_8) AS pushkin
    WHERE
      (synalog_outer.synalog_k0 > 5) AND
      (synalog_outer.synalog_k0 < 3) AND
      (synalog_outer.synalog_k0 = x_8)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY x NULLS LAST;
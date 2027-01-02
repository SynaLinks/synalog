-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM VALUES
  (1, ARRAY(1, 2, 3)),
  (2, CAST(ARRAY() AS ARRAY<BIGINT>)),
  (3, ARRAY(7)),
  (4, ARRAY(5, 5, 9, 1)),
  (5, CAST(null AS ARRAY<DOUBLE>))
AS UNUSED_TABLE_NAME(k, l))
SELECT
  synalog_computed.synalog_v0 AS k,
  synalog_computed.synalog_c0 AS v
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_L.k AS synalog_v0,
      t_0_L.l AS synalog_v1
    FROM
      t_1_L AS t_0_L
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      SUM(x_6) AS synalog_value,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, LATERAL (SELECT explode(synalog_outer.synalog_k1) AS x_5) AS pushkin, LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(x_5 AS BIGINT)), x -> x < x_5)) AS x_6) AS pushkin
    GROUP BY synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed ORDER BY k NULLS LAST;
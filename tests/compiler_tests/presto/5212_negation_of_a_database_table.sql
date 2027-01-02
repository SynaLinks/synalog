-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  synalog_computed.synalog_v0 AS npi
FROM
  (WITH synalog_read0 AS (
    SELECT
      providers.npi AS synalog_v0,
      providers.scheme AS synalog_v1
    FROM
      providers
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, ground_truth
    WHERE
      (synalog_outer.synalog_k0 = ground_truth.npi) AND
      (synalog_outer.synalog_k1 = ground_truth.scheme)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);
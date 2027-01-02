-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_U AS (SELECT * FROM VALUES
  (1),
  (2)
AS UNUSED_TABLE_NAME(u))
SELECT
  synalog_computed.synalog_v0 AS u,
  synalog_computed.synalog_c0 AS l
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_U.u AS synalog_v0
    FROM
      t_1_U AS t_0_U
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(false) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer
    WHERE
      (synalog_outer.synalog_k0 = 1)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed ORDER BY u NULLS LAST;
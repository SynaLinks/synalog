-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_P AS (SELECT * FROM VALUES
  ("a", 1),
  ("b", 2)
AS UNUSED_TABLE_NAME(n, k))
SELECT
  synalog_computed.synalog_v0 AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      P.n AS synalog_v0
    FROM
      t_0_P AS P
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_0_P AS t_1_P
    WHERE
      (synalog_outer.synalog_k0 = t_1_P.n) AND
      (t_1_P.k = 1)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);
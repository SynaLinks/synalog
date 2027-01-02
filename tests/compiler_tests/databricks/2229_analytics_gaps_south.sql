-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_S AS (SELECT * FROM VALUES
  ("north", 1, 5),
  ("north", 2, 8),
  ("north", 3, 3),
  ("north", 5, 9),
  ("north", 6, 1),
  ("south", 1, 7),
  ("south", 2, 7),
  ("south", 4, 2),
  ("south", 5, 6),
  ("east", 2, 4),
  ("east", 3, 11),
  ("east", 4, 6),
  ("east", 5, 10),
  ("east", 7, 3)
AS UNUSED_TABLE_NAME(r, d, v)),
t_2_D AS (SELECT
  S.d AS d
FROM
  t_3_S AS S
WHERE
  (S.r = "south")
GROUP BY 1),
t_0_B AS (SELECT
  MIN(t_1_D.d) AS lo,
  MAX(t_1_D.d) AS hi
FROM
  t_2_D AS t_1_D
HAVING COUNT(*) >= 0)
SELECT
  synalog_computed.synalog_v0 AS d
FROM
  (WITH synalog_read0 AS (
    SELECT
      x_3 AS synalog_v0
    FROM
      t_0_B AS B, LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(((B.hi) + (1)) AS BIGINT)), x -> x < ((B.hi) + (1)))) AS x_3) AS pushkin
    WHERE
      (x_3 > B.lo)
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_2_D AS t_4_D
    WHERE
      (t_4_D.d = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);
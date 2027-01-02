-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_S AS (SELECT * FROM VALUES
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
t_1_Val AS (SELECT
  t_2_S.v AS v
FROM
  t_0_S AS t_2_S
WHERE
  (t_2_S.r = "south")
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS d,
  ((1) + (COALESCE(synalog_computed.synalog_c0, 0))) AS rank
FROM
  (WITH synalog_read0 AS (
    SELECT
      S.d AS synalog_v0,
      S.v AS synalog_v1
    FROM
      t_0_S AS S
    WHERE
      (S.r = "south")
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      SUM(1) AS synalog_value,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, t_1_Val AS Val
    WHERE
      (Val.v > synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed ORDER BY d NULLS LAST, rank NULLS LAST;
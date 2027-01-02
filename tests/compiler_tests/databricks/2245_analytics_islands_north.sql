-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_4_S AS (SELECT * FROM VALUES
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
t_3_D AS (SELECT
  S.d AS d
FROM
  t_4_S AS S
WHERE
  (S.r = "north")
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS first,
  MIN(synalog_computed.synalog_v1) AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_1_D.d AS synalog_v0,
      t_2_D.d AS synalog_v1
    FROM
      t_3_D AS t_1_D, t_3_D AS t_2_D
    WHERE
      (t_2_D.d >= t_1_D.d)
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0, synalog_s1.synalog_value AS synalog_c1
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_3_D AS t_6_D
    WHERE
      (t_6_D.d = ((synalog_outer.synalog_k0) - (1)))
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, t_3_D AS t_7_D
    WHERE
      (t_7_D.d = ((synalog_outer.synalog_k1) + (1)))
    GROUP BY synalog_outer.synalog_k1
  ) AS synalog_s1 ON synalog_s1.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) AND
  (synalog_computed.synalog_c1 IS NULL)
GROUP BY 1 ORDER BY first NULLS LAST, last NULLS LAST;
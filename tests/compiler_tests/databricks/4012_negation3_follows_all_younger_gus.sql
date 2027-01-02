-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_U AS (SELECT * FROM VALUES
  ("ann", 31),
  ("bob", 25),
  ("cid", 40),
  ("dee", 19),
  ("eve", 52),
  ("fay", 28),
  ("gus", 35)
AS UNUSED_TABLE_NAME(u, age)),
t_3_F AS (SELECT * FROM VALUES
  ("ann", "bob"),
  ("bob", "ann"),
  ("bob", "cid"),
  ("cid", "dee"),
  ("dee", "cid"),
  ("eve", "ann"),
  ("fay", "fay"),
  ("ann", "cid")
AS UNUSED_TABLE_NAME(a, b))
SELECT
  1 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_U.age AS synalog_v0
    FROM
      t_1_U AS t_0_U
    WHERE
      (t_0_U.u = "gus")
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_computed.synalog_v0 AS synalog_k0
    FROM
      (WITH synalog_read1 AS (
        SELECT
          synalog_outer.synalog_k0 AS synalog_v0,
          t_2_U.u AS synalog_v1
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_U AS t_2_U
        WHERE
          (t_2_U.age < synalog_outer.synalog_k0)
      )
      SELECT synalog_read1.synalog_v0 AS synalog_v0, synalog_read1.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read1
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_k1 AS synalog_k1
        FROM
          (SELECT DISTINCT synalog_v1 AS synalog_k1 FROM synalog_read1) AS synalog_outer, t_3_F AS F
        WHERE
          (F.a = "gus") AND
          (F.b = synalog_outer.synalog_k1)
        GROUP BY synalog_outer.synalog_k1
      ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read1.synalog_v1) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
    GROUP BY synalog_computed.synalog_v0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_O AS (SELECT * FROM VALUES
  (1, "ann", 30),
  (2, "ann", 12),
  (3, "bob", 50),
  (4, "cid", 7),
  (5, "cid", 7),
  (6, "cid", 40),
  (7, "bob", 5)
AS UNUSED_TABLE_NAME(id, c, amt))
SELECT
  synalog_computed.synalog_v0 AS id,
  ((1) + (COALESCE(synalog_computed.synalog_c0, 0))) AS r
FROM
  (WITH synalog_read0 AS (
    SELECT
      O.id AS synalog_v0,
      O.c AS synalog_v1,
      O.amt AS synalog_v2
    FROM
      t_0_O AS O
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      SUM(1) AS synalog_value,
      synalog_outer.synalog_k1 AS synalog_k1,
      synalog_outer.synalog_k2 AS synalog_k2
    FROM
      (SELECT DISTINCT synalog_v1 AS synalog_k1, synalog_v2 AS synalog_k2 FROM synalog_read0) AS synalog_outer, t_0_O AS t_1_O
    WHERE
      (t_1_O.amt > synalog_outer.synalog_k2) AND
      (t_1_O.c = synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k1, synalog_outer.synalog_k2
  ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1 AND synalog_s0.synalog_k2 IS NOT DISTINCT FROM synalog_read0.synalog_v2) AS synalog_computed ORDER BY id NULLS LAST;
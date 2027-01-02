-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_C AS (SELECT * FROM VALUES
  ("ann"),
  ("bob"),
  ("cid"),
  ("dee")
AS UNUSED_TABLE_NAME(c)),
t_3_O AS (SELECT * FROM VALUES
  (1, "ann", 30),
  (2, "ann", 12),
  (3, "bob", 50),
  (4, "cid", 7),
  (5, "cid", 7),
  (6, "cid", 40),
  (7, "bob", 5)
AS UNUSED_TABLE_NAME(id, c, amt))
SELECT
  synalog_computed.synalog_v0 AS c,
  synalog_computed.synalog_c0 AS best
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_C.c AS synalog_v0
    FROM
      t_1_C AS t_0_C
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      GET(SORT_ARRAY(COLLECT_LIST(STRUCT(O.amt IS NOT NULL AS known, O.amt AS value, O.id IS NOT NULL AS some, O.id AS key, O.id AS arg)), false), 0).arg AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_3_O AS O
    WHERE
      (O.c = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed ORDER BY c NULLS LAST;
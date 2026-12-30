-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_O AS (SELECT * FROM VALUES
  (1, "ann", 30),
  (2, "ann", 12),
  (3, "bob", 50),
  (4, "cid", 7),
  (5, "cid", 7),
  (6, "cid", 40),
  (7, "bob", 5)
AS UNUSED_TABLE_NAME(id, c, amt)),
t_3_C AS (SELECT * FROM VALUES
  ("ann"),
  ("bob"),
  ("cid"),
  ("dee")
AS UNUSED_TABLE_NAME(c))
SELECT
  t_0_C.c AS c,
  (SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(O.amt IS NOT NULL AS known, O.amt AS value, O.id IS NOT NULL AS some, O.id AS key, O.id AS arg)), false), 0).arg AS synalog_value
FROM
  t_2_O AS O
WHERE
  (O.c = t_0_C.c)) AS best
FROM
  t_3_C AS t_0_C ORDER BY c NULLS LAST;
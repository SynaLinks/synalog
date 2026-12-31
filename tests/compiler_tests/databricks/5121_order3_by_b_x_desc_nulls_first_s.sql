-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_R AS (SELECT * FROM VALUES
  (1, 5, "b", true),
  (2, null, "a", false),
  (3, 2, null, true),
  (4, 5, "c", null),
  (5, -1, "B", false),
  (6, 2, "a", true),
  (7, null, null, false),
  (8, 9, "aa", true)
AS UNUSED_TABLE_NAME(k, x, s, b))
SELECT
  R.k AS k,
  R.b AS b,
  R.x AS x,
  R.s AS s
FROM
  t_0_R AS R ORDER BY b NULLS LAST, x desc nulls first, s NULLS LAST, k NULLS LAST;
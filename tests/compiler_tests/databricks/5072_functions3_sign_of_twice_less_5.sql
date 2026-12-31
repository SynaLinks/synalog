-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_V AS (SELECT * FROM VALUES
  (1, 3, "ab"),
  (2, -4, "hello"),
  (3, 0, ""),
  (4, null, "x"),
  (5, 12, null),
  (6, 7, "seven")
AS UNUSED_TABLE_NAME(k, x, s))
SELECT
  t_0_V.k AS k,
  CASE WHEN (((((((((((t_0_V.x) + (1))) + (1))) - (2))) + (t_0_V.x))) - (5)) > 0) THEN 1 WHEN (((((((((((t_0_V.x) + (1))) + (1))) - (2))) + (t_0_V.x))) - (5)) < 0) THEN -1 ELSE 0 END AS v
FROM
  t_2_V AS t_0_V ORDER BY k NULLS LAST;
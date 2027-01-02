-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM VALUES
  (1, 5, "a"),
  (2, -3, null),
  (3, 0, "c"),
  (4, null, "d"),
  (5, 12, null),
  (6, 7, "f")
AS UNUSED_TABLE_NAME(k, x, s))
SELECT
  t_0_V.k AS k,
  CASE WHEN (t_0_V.x IS null) THEN null WHEN (t_0_V.x < 0) THEN 0 WHEN (t_0_V.x < 3) THEN 1 WHEN (t_0_V.x < 6) THEN 2 WHEN (t_0_V.x < 9) THEN 3 WHEN (t_0_V.x < 12) THEN 4 ELSE 5 END AS v
FROM
  t_1_V AS t_0_V ORDER BY k NULLS LAST;
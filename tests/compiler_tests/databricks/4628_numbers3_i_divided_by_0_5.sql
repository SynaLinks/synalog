-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_X AS (SELECT * FROM VALUES
  (1, 17),
  (2, -17),
  (3, 4),
  (4, 0),
  (5, null),
  (6, 3000000000),
  (7, -1),
  (8, 9)
AS UNUSED_TABLE_NAME(k, x))
SELECT
  t_0_X.k AS k,
  (CAST(t_0_X.x AS DOUBLE) / NULLIF(0.5E0, 0)) AS v
FROM
  t_1_X AS t_0_X ORDER BY k NULLS LAST;
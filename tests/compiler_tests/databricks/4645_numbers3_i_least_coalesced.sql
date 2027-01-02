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
  (CASE WHEN COALESCE(t_0_X.x, 0) IS NULL OR 1 IS NULL THEN NULL ELSE LEAST(COALESCE(t_0_X.x, 0), 1) END) AS v
FROM
  t_1_X AS t_0_X ORDER BY k NULLS LAST;
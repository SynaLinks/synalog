-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_F AS (SELECT * FROM VALUES
  (1, 0.0E0),
  (2, -0.0E0),
  (3, ((0.0E0) * (-1)))
AS UNUSED_TABLE_NAME(i, x))
SELECT
  F.i AS i
FROM
  t_0_F AS F
WHERE
  (F.x = 0) ORDER BY i NULLS LAST;
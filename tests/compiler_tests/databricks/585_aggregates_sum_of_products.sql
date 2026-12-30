-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (2, 3),
  (1, 5)
AS UNUSED_TABLE_NAME(p, q))
SELECT
  SUM(((V.p) * (V.q))) AS t
FROM
  t_0_V AS V
HAVING COUNT(*) >= 0;
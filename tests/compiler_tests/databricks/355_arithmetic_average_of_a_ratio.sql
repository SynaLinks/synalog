-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1, 2),
  (1, 1)
AS UNUSED_TABLE_NAME(a, b))
SELECT
  AVG(((V.a) / NULLIF(V.b, 0))) AS r
FROM
  t_0_V AS V
HAVING COUNT(*) >= 0;
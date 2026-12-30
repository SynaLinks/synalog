-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1),
  (null),
  (2)
AS UNUSED_TABLE_NAME(x))
SELECT
  SUM(V.x) AS t
FROM
  t_0_V AS V
HAVING COUNT(*) >= 0;
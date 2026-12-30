-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (null),
  (4),
  (9)
AS UNUSED_TABLE_NAME(x))
SELECT
  MIN(V.x) AS m
FROM
  t_0_V AS V
HAVING COUNT(*) >= 0;
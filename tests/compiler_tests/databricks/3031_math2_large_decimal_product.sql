-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM VALUES
  (2.5E0),
  (1000000)
AS UNUSED_TABLE_NAME(x))
SELECT
  MAX(((((t_0_V.x) * (t_0_V.x))) * (2.5E0))) AS v
FROM
  t_1_V AS t_0_V
HAVING COUNT(*) >= 0;
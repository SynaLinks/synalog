-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_G AS (SELECT * FROM VALUES
  (9223372036854775806),
  (1)
AS UNUSED_TABLE_NAME(x))
SELECT
  SUM(G.x) AS t
FROM
  t_0_G AS G
HAVING COUNT(*) >= 0;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_N AS (SELECT * FROM VALUES
  (-7),
  (-2),
  (0),
  (3),
  (12),
  (1099511627776)
AS UNUSED_TABLE_NAME(x))
SELECT
  MIN(N.x) AS m
FROM
  t_0_N AS N
HAVING COUNT(*) >= 0;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_S AS (SELECT
  MIN(x_5) AS lo,
  MAX(x_5) AS hi
FROM
  LATERAL (SELECT explode(ARRAY(1, 2, 3)) AS x_5) AS pushkin
HAVING COUNT(*) >= 0)
SELECT
  S.lo AS lo,
  S.hi AS hi
FROM
  t_0_S AS S;
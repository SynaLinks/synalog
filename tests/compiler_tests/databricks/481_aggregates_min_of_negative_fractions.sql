-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MIN(x_2) AS m
FROM
  LATERAL (SELECT explode(ARRAY(-1.5E0, -2.5E0, 0.5E0)) AS x_2) AS pushkin
HAVING COUNT(*) >= 0;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MAX(x_1) AS m
FROM
  LATERAL (SELECT explode(ARRAY(100, 9, 10)) AS x_1) AS pushkin
HAVING COUNT(*) >= 0;
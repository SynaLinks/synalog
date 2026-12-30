-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  AVG(x_2) AS m
FROM
  LATERAL (SELECT explode(ARRAY(1, 2, 3, 4)) AS x_2) AS pushkin
HAVING COUNT(*) >= 0;
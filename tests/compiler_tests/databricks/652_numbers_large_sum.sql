-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(((CAST(ROUND(x_2) AS BIGINT)) * (1000000000))) AS t
FROM
  LATERAL (SELECT explode(ARRAY(1, 2, 3)) AS x_2) AS pushkin
HAVING COUNT(*) >= 0;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(x_0) AS s
FROM
  LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(0 AS BIGINT)), x -> x < 0)) AS x_0) AS pushkin
HAVING COUNT(*) >= 0;
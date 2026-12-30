-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS c
FROM
  LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(6 AS BIGINT)), x -> x < 6)) AS x_0) AS pushkin, LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(6 AS BIGINT)), x -> x < 6)) AS x_1) AS pushkin
WHERE
  (x_0 < x_1)
HAVING COUNT(*) >= 0;
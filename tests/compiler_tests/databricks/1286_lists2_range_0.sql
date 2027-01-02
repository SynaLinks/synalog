-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS x
FROM
  LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(0 AS BIGINT)), x -> x < 0)) AS x_1) AS pushkin ORDER BY x NULLS LAST;
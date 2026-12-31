-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS x
FROM
  LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(3 AS BIGINT)), x -> x < 3)) AS x_1) AS pushkin ORDER BY x NULLS LAST;
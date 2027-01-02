-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_11 AS x,
  ((x_11) * (x_11)) AS sq
FROM
  LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(5 AS BIGINT)), x -> x < 5)) AS x_11) AS pushkin ORDER BY x NULLS LAST;
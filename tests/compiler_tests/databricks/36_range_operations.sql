-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_7 AS x,
  ((x_7) * (x_7)) AS squared
FROM
  LATERAL (SELECT explode(FILTER(SEQUENCE(0, CAST(5 AS BIGINT)), x -> x < 5)) AS x_7) AS pushkin
WHERE
  (x_7 > 1) ORDER BY x NULLS LAST;
-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_9 AS c,
  (ARRAY_CONTAINS(FILTER(ARRAY("red", "blue", "yellow"), x -> x IS NOT NULL), x_9)) AS is_primary
FROM
  LATERAL (SELECT explode(ARRAY("red", "green", "blue")) AS x_9) AS pushkin ORDER BY c NULLS LAST;
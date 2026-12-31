-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  baskets.id AS id
FROM
  baskets, LATERAL (SELECT explode(baskets.items) AS x_3) AS pushkin
WHERE
  ("ink" = x_3) ORDER BY id NULLS LAST;
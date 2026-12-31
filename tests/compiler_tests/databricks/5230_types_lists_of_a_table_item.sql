-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  baskets.id AS id,
  x_4 AS item
FROM
  baskets, LATERAL (SELECT explode(baskets.items) AS x_4) AS pushkin ORDER BY id NULLS LAST, item NULLS LAST;
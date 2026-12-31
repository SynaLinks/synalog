-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS x
FROM
  LATERAL (SELECT explode(ARRAY(5, 3, 9, 1, 7)) AS x_1) AS pushkin ORDER BY x NULLS LAST LIMIT 10;
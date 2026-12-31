-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_2 AS x
FROM
  LATERAL (SELECT explode(ARRAY()) AS x_2) AS pushkin
WHERE
  (1 = x_2);